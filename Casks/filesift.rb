cask "filesift" do
  version "0.6.0"
  sha256 "bc45309aa2733528ee0a58eedb254ca0ea8763ac50577fc222a466130a122294"

  url "https://github.com/ytyng/filesift/releases/download/v#{version}/Filesift_#{version}_universal.dmg"
  name "Filesift"
  desc "Sort a folder of images: keep the good ones, trash the rest"
  homepage "https://github.com/ytyng/filesift"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Filesift.app"

  # com.ytyng.filesift is the `identifier` in src-tauri/tauri.conf.json, which
  # Tauri writes into CFBundleIdentifier. These are the paths a Tauri (WKWebView)
  # app creates; zap skips any that do not exist, so the list leans wide.
  zap trash: [
    "~/Library/Caches/com.ytyng.filesift",
    "~/Library/Preferences/com.ytyng.filesift.plist",
    "~/Library/Saved Application State/com.ytyng.filesift.savedState",
    "~/Library/WebKit/com.ytyng.filesift",
  ]
end
