cask "appcycle" do
  version "0.1.17"
  sha256 "1c1c173b17933d720cf2368ef1b062562aa5567ac877cc41caccc92079508530"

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
