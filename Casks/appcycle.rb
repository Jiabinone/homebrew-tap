cask "appcycle" do
  version "0.1.12"
  sha256 "cb1bddef1d5a3b7a23b1d80966e7a0c7dc363402df56bf9fd228ce7a3d4c734d"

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
