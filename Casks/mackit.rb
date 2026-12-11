cask "mackit" do
  version "0.1.2"
  sha256 "3a5e705a738820a5a6372a258714d34d5e32f26c8e275f700aed388863d0629f"

  url "https://github.com/hongmono/mackit/releases/download/v#{version}/MacKit-#{version}.zip"
  name "MacKit"
  desc "Menu bar utility for key remapping, input source HUD and trackpad tab switching"
  homepage "https://github.com/hongmono/mackit"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "MacKit.app"

  uninstall quit: "com.hongmono.mackit"

  zap trash: [
    "~/Library/Logs/MacKit",
    "~/Library/Preferences/com.hongmono.mackit.plist",
  ]
end
