cask "development-starter" do
  version "0.6.0"
  sha256 "53e48c44efc2f1bc0c1ac46364f7a298a476675a65f2f1d5eeae7274c2a2bb82"

  url "https://github.com/ytyng/development-starter/releases/download/v#{version}/development-starter_#{version}_universal.dmg"
  name "development-starter"
  desc "Launcher for opening projects in ~/workspace with VS Code, Claude Code, Codex and more"
  homepage "https://github.com/ytyng/development-starter"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "development-starter.app"

  # com.ytyng.development-starter is the `identifier` in src-tauri/tauri.conf.json.
  zap trash: [
    "~/Library/Caches/com.ytyng.development-starter",
    "~/Library/Preferences/com.ytyng.development-starter.plist",
    "~/Library/Saved Application State/com.ytyng.development-starter.savedState",
    "~/Library/WebKit/com.ytyng.development-starter",
  ]
end
