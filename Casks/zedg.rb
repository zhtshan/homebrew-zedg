cask "zedg" do
  version "1.31.0"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.31.0/zedg-zh-cn-macos-aarch64-v1.31.0.dmg"
    sha256 "148c7feade4382875083c5a3c6f404da91d35616a5495df350a2c016f4f58542"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.31.0/zedg-zh-cn-macos-x86_64-v1.31.0.dmg"
    sha256 "0e0dfbbdda8b9401080825c67e4dd995a515cc562762384ec8ff823b0fc20bbc"
  end

  name "ZedG"
  desc "Zed Editor (Localized / 汉化版)"
  homepage "https://github.com/zhtshan/zed-globalization"

  depends_on macos: :ventura

  app "ZedG.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-rd", "com.apple.quarantine", "{{appdir}}/ZedG.app"]
  end

  zap trash: [
    "~/Library/Application Support/Zed",
    "~/Library/Caches/dev.zed.Zed",
    "~/Library/Preferences/dev.zed.Zed.plist",
  ]
end
