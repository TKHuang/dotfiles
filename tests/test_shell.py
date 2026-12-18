import os
from pathlib import Path
import subprocess
import tempfile
import unittest

ROOT = Path(__file__).resolve().parents[1]


class ShellTests(unittest.TestCase):
    def setUp(self):
        tmp = tempfile.TemporaryDirectory()
        self.addCleanup(tmp.cleanup)
        self.home = Path(tmp.name) / "home with spaces"
        self.home.mkdir()
        (self.home / ".dotfiles").symlink_to(ROOT)
        self.env = dict(HOME=str(self.home), PATH=os.environ["PATH"], USER="tester")

    def install(self):
        subprocess.run(["bash", str(ROOT / "install-configs.sh")],
                       check=True, env=self.env, cwd=self.home, capture_output=True)

    def test_repeatable_shell_only(self):
        rc = self.home / ".zshrc"
        rc.write_text("old")
        self.install()
        self.install()
        self.assertEqual(rc.resolve(), ROOT / ".zshrc")
        self.assertEqual([p.read_text() for p in self.home.glob(".zshrc.before-*")], ["old"])
        for name in [".codex", ".claude", ".mackup", ".mackup.cfg"]:
            self.assertFalse((self.home / name).exists())

    def test_shell_before_plugins_are_installed(self):
        self.install()
        result = subprocess.run(
            ["/bin/zsh", "-lic", """
            [[ $+aliases[gs] == 1 && $+aliases[k] == 1 && $+functions[ssh] == 1 ]] || exit 2
            [[ $_comps[bun] == _bun && $_comps[docker] == _docker ]] || exit 3
            [[ $PATH != *fnm_multishells* ]] || exit 4
            """],
            env={**self.env, "TERM": "xterm-256color", "PATH": "/usr/bin:/bin:/usr/sbin:/sbin"},
            cwd=self.home, capture_output=True, text=True, timeout=20,
        )
        self.assertEqual(result.returncode, 0, result.stderr)

    def test_developer_configs_and_local_overrides(self):
        self.install()
        for name in (".tmux.conf", ".tmux.conf.local", ".vimrc", ".tarignore",
                     ".config/git/ignore", ".config/btop/btop.conf",
                     "Library/Application Support/Cursor/User/keybindings.json"):
            path = self.home / name
            self.assertTrue(path.is_symlink() and path.resolve().is_file(), name)
        git = self.home / ".gitconfig"
        ssh = self.home / ".ssh/config"
        self.assertIn(".dotfiles/config/git/config", git.read_text())
        self.assertIn(".dotfiles/ssh/common", ssh.read_text())
        git.write_text("[user]\n    name = Local\n")
        ssh.write_text("Host private\n")
        self.install()
        self.assertEqual(git.read_text(), "[user]\n    name = Local\n")
        self.assertEqual(ssh.read_text(), "Host private\n")
