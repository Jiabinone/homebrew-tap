cask "appcycle" do
  version "0.1.7"
  sha256 "fba90c082dd3f650ce96d584399c56bf35b399149a419e6ab1ec2856cb264be4"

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
