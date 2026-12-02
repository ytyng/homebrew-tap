cask "beckwell" do
  version "0.44.0"
  sha256 "8af738364b15458b6f86b906645c24d5c20bd57cbec288caac9c60a17dafe446"

  url "https://github.com/ytyng/beckwell/releases/download/v#{version}/Beckwell_#{version}_universal.dmg"
  name "Beckwell"
  desc "Tabbed terminal and chat window for Claude Code and Codex, locally or over SSH / Kubernetes"
  homepage "https://github.com/ytyng/beckwell"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "Beckwell.app"
  # The app detects being run through a symlink and acts as a command-line
  # client (`beckwell -p "..."`, `beckwell --target NAME DIR`), so the symlink
  # Homebrew makes replaces the app's own "Install beckwell CLI" menu item.
  binary "#{appdir}/Beckwell.app/Contents/MacOS/beckwell"

  # com.ytyng.beckwell is the `identifier` in src-tauri/tauri.conf.json. The
  # user's config.yaml under ~/.config/beckwell is left alone.
  zap trash: [
    "~/Library/Caches/com.ytyng.beckwell",
    "~/Library/Preferences/com.ytyng.beckwell.plist",
    "~/Library/Saved Application State/com.ytyng.beckwell.savedState",
    "~/Library/WebKit/com.ytyng.beckwell",
  ]
end
