cask "development-starter" do
  version "0.10.0"
  sha256 "ea471d8cd289586911b2a45096ebdc8f598a9d67e79028f8939019d3353faa47"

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
