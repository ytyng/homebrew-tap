cask "textpad" do
  version "0.8.1"
  sha256 "84893cc65ac7cd3ea0422bef4f07387beaca46b4e0bccb45fad5b2c184d09612"

  url "https://github.com/ytyng/textpad/releases/download/v#{version}/Textpad_#{version}_universal.dmg"
  name "Textpad"
  desc "Markdown scratchpad with auto-save, file history, AI completion and voice input"
  homepage "https://github.com/ytyng/textpad"

  livecheck do
    url :url
    strategy :github_latest
  end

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
