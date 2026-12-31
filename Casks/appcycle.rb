cask "appcycle" do
  version "0.1.19"
  sha256 "d033280407e9bfab575f67b948aad73bacd99e985597f3e6fa67c362af250ce6"

  url "https://github.com/Jiabinone/AppCycle/releases/download/v#{version}/AppCycle-#{version}-arm64-macos.zip"
  name "AppCycle"
  desc "Native macOS app lifecycle manager built with Rust and GPUI"
  homepage "https://github.com/Jiabinone/AppCycle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "AppCycle.app"

  uninstall quit: "com.appcycle.desktop"

  zap trash: [
    "~/Library/Application Support/com.appcycle.desktop",
    "~/Library/Caches/com.appcycle.desktop",
    "~/Library/LaunchAgents/com.appcycle.desktop.login.plist",
    "~/Library/Preferences/com.appcycle.desktop.plist",
  ]
end
