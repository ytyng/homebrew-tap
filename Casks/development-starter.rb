cask "development-starter" do
  version "0.7.4"
  sha256 "67262c3e1bb0e4c7f641ccecba20c774f4e4213b243beffb851295b12115272e"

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
