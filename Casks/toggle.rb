cask "toggle" do
  version "1.8.1"
  sha256 "9168c92d2ea1ca87005fea8ecfe0270fb066e88a911311fcd29c81cbdf5719e3"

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
