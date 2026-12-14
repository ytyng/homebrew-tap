cask "development-starter" do
  version "0.7.3"
  sha256 "51a6ba998f1b35dac159c1d7b5099b5e18ef08c6df174a4a9a5f3fa387c4f192"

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
