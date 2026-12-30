# Homebrew tap for Ask Key

[Ask Key](https://askkey.sudohg.com/) keeps credentials on your Mac and asks you before AI agents use them. It needs Apple silicon and macOS 14 or later.

```bash
brew install --cask sudohg/tap/askkey
```

The cask installs the notarized DMG from the [AskKey releases](https://github.com/sudoHG/AskKey/releases). Ask Key then updates itself, so `brew upgrade` skips it unless you add `--greedy`.

`brew uninstall --cask askkey` removes the app and keeps your credentials. Even `--zap` leaves the credential library in place. To erase it, choose **Erase Local Data…** in Settings before you uninstall. The [uninstall notes](https://github.com/sudoHG/AskKey#uninstall) cover sync, paired iPhones and connected agents.

Report problems in the [AskKey repository](https://github.com/sudoHG/AskKey/issues).

---

[请旨](https://askkey.sudohg.com/zh/) 把凭证存在你的 Mac 上，AI Agent 要用时先问你。需要 Apple 芯片和 macOS 14 或更高版本，用上面的命令安装。之后请旨会自己更新。`brew uninstall --cask askkey` 只删除应用，不会删除凭证。
