cask "textpad" do
  version "0.11.0"
  sha256 "c71ecff90678c08990c2087c2b49513bdf9c2f4450dd10c6dbf3e3a7ea28a3db"

  url "https://github.com/ytyng/textpad/releases/download/v#{version}/Textpad_#{version}_universal.dmg"
  name "Textpad"
  desc "Markdown scratchpad with auto-save, file history, AI completion and voice input"
  homepage "https://github.com/ytyng/textpad"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true

  app "Textpad.app"

  # com.ytyng.textpad is the `identifier` in src-tauri/tauri.conf.json. The
  # user's notes and config.yaml under ~/.config/textpad are left alone.
  zap trash: [
    "~/Library/Caches/com.ytyng.textpad",
    "~/Library/Preferences/com.ytyng.textpad.plist",
    "~/Library/Saved Application State/com.ytyng.textpad.savedState",
    "~/Library/WebKit/com.ytyng.textpad",
  ]
end
