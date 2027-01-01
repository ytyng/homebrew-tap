cask "development-starter" do
  version "0.11.0"
  sha256 "45bf36458baab2cc807928e0a86577ed38ab07f288a917bb6c197e40fbb2c07a"

  url "https://github.com/ytyng/development-starter/releases/download/v#{version}/development-starter_#{version}_universal.dmg"
  name "development-starter"
  desc "Launcher for opening projects in ~/workspace with VS Code, Claude Code, Codex and more"
  homepage "https://github.com/ytyng/development-starter"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "development-starter.app"

  # com.ytyng.development-starter is the `identifier` in src-tauri/tauri.conf.json.
  zap trash: [
    "~/Library/Caches/com.ytyng.development-starter",
    "~/Library/Preferences/com.ytyng.development-starter.plist",
    "~/Library/Saved Application State/com.ytyng.development-starter.savedState",
    "~/Library/WebKit/com.ytyng.development-starter",
  ]
end
