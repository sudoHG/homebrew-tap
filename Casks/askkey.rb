cask "askkey" do
  version "0.9.0"
  sha256 "22cecf96a02c91802554ed305ee33e53843a3177ef397d9ce998695459aebaf2"

  url "https://github.com/sudoHG/AskKey/releases/download/v#{version}/AskKey-#{version}.dmg",
      verified: "github.com/sudoHG/AskKey/"
  name "Ask Key"
  name "请旨"
  desc "Local credential store that asks before AI agents use a secret"
  homepage "https://askkey.sudohg.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Ask Key.app"

  uninstall quit: "com.sudohg.askkey.app"

  # The credential library and its keychain items are left out on purpose:
  # removing the app must never destroy stored credentials.
  zap trash: [
    "~/Library/Caches/com.sudohg.askkey.app",
    "~/Library/HTTPStorages/com.sudohg.askkey.app",
    "~/Library/HTTPStorages/com.sudohg.askkey.app.binarycookies",
    "~/Library/Preferences/com.sudohg.askkey.app.plist",
  ]
end
