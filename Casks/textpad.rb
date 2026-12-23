cask "textpad" do
  version "0.10.0"
  sha256 "190342b5dcd8c4ceaf0eaf6b739688a1edbabbfa84ade668ea7ed3b154e4ce4e"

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
