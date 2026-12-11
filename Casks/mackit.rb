cask "mackit" do
  version "0.1.1"
  sha256 "56e7b3f5a593657af22b954c6ea9743d2e8957ecfc3b1bd06c0683df95e48eaa"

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
