cask "touchmouse" do
  version "1.7.0"
  sha256 "1249bc9df393d01af421129536a2958235773edcb490259343ee648c55e0b42c"

  url "https://github.com/zainalabidin85/macos-touchscreen/releases/download/v#{version}/touchmouse-v#{version}-macos.dmg"
  name "touchmouse"
  desc "Makes touchscreen monitors work on macOS"
  homepage "https://github.com/zainalabidin85/macos-touchscreen"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "touchmouse.app"

  uninstall quit: "com.touchmouse"

  zap trash: [
    "~/Library/Logs/touchmouse.log",
    "~/Library/Preferences/com.touchmouse.plist",
  ]

  caveats <<~EOS
    touchmouse is not notarized (there is no paid Apple Developer account behind it).
    The first time you open it, macOS blocks it: click Done, then go to
    System Settings > Privacy & Security and click Open Anyway.

    Then switch touchmouse on under Input Monitoring and Accessibility;
    its window opens the right lists for you. Step-by-step guide with pictures:
      https://github.com/zainalabidin85/macos-touchscreen#install
  EOS
end
