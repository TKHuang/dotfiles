# macOS Dotfiles

Git 管理 Zsh 啟動檔、Antigen、Starship、別名、補全、tmux、Vim、Cursor 快捷鍵與片段、btop、SketchyBar 和忽略清單。密碼和私鑰請留在儲存庫外。

## 換機

先確認最新版本已推到自己的遠端，或直接把本機儲存庫連同 .git 搬到新 Mac。新機需能執行 Git。請將自己的儲存庫網址設為 `DOTFILES_REMOTE`。目前只使用 `main` 分支。

```sh
git clone --branch main "${DOTFILES_REMOTE:?請先設定儲存庫網址}" ~/.dotfiles
cd ~/.dotfiles
./fresh.sh
exec zsh -l
```

`fresh.sh` 會補齊 Homebrew、命令列工具、Antigen 和 fnm 的 Node 24.20.0。第一次開啟 Zsh 時 Antigen 需要網路下載外掛。優先使用 Bun，Node 供仍需它的工具使用。切換目錄不會自動切換 Node。選用桌面程式另列在 `Brewfile.apps`，先檢查清單再執行 `brew bundle --file Brewfile.apps`。

已有工具時直接執行 `./install-configs.sh` 即可重建連結。現有檔案會另存為 .before-dotfiles.*。安裝程式預設保留現有 Git、SSH 設定與 AI 指令。上游原作者的選用設定保留在 `--upstream` 模式，會取代個人設定，請先檢查。舊版 .macos 也不會自動執行。

## 個人設定與備份

- 新機會建立本機 `~/.gitconfig` 與 `~/.ssh/config`，分別引入 `~/.dotfiles/config/git/config` 和 `~/.dotfiles/ssh/common`。請另行設定 Git 姓名、信箱、憑證助手與私人 SSH 主機。已有這兩個檔案時安裝程式會保留原檔，請檢查是否已有對應的 include。
- 上游的 `--upstream` 模式會替換這兩個檔案及 AI 指令，平常請使用預設模式。
- Git 只備份已提交並推送的設定。換機前請先驗證加密備份可以還原，另行保管私鑰、連線資訊、應用程式資料及本機設定。先還原私人資料，再執行安裝腳本並檢查符號連結。
- 桌面程式可能會將符號連結換成普通檔案。重新安裝前請先確認本機變更，安裝程式會留下 `.before-dotfiles.*` 副本。

## 維護

- 修改別名用 `aliases.zsh`，路徑用 `path.zsh`，函式用 `functions.zsh`。密鑰不要放進這些檔案。
- 更新前確認 `git status`，以 `git fetch upstream` 和 `git log HEAD..upstream/main` 檢查 driesvints/dotfiles 的改動，保留本機安裝流程。
- 用 `python3 -B -m unittest discover -s tests -v` 驗證安裝與還原。測試使用臨時家目錄。
