cask "toggle" do
  version "1.9.0"
  sha256 "e93edb5c4d82b6893f63b32a88f3d42dc53c2c92991418222e9c75d8957693e9"

  url "https://github.com/lu-zhengda/toggle/releases/download/v#{version}/Toggle-#{version}.dmg"
  name "Toggle"
  desc "Menu bar app for one-tap system switches"
  homepage "https://github.com/lu-zhengda/toggle"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Toggle.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{staged_path}}/Toggle.app"]
  end

  zap trash: [
    "~/Library/Preferences/com.local.toggle.plist",
    "~/Library/Preferences/com.zhengdalu.toggle.plist",
  ]
end
