cask "mackit" do
  version "0.1.3"
  sha256 "ef35b5b30d354ebddbf693cf7a5b9e98be5edb5e838a21e35d2b3d19bfdc22be"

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
