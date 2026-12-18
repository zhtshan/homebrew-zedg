cask "zedg-preview" do
  version "1.34.0-pre.2"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.2/zedg-zh-cn-macos-aarch64-v1.34.0-pre.dmg"
    sha256 "fd2a4453a3c81ca18dc18fa60f139c095f6d92e63d29ba5419a8b47b0a7d49bb"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.2/zedg-zh-cn-macos-x86_64-v1.34.0-pre.dmg"
    sha256 "479f698d217b36c3b69071be387dbcfb1fdd386918e010f739b36b6870920257"
  end

  name "ZedG"
  desc "Zed Editor (Localized / 汉化版) - Preview"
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
