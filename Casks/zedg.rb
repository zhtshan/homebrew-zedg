cask "zedg" do
  version "1.30.2"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.30.2/zedg-zh-cn-macos-aarch64-v1.30.2.dmg"
    sha256 "7dae7c9c78b802d51d68a307bcd135543f46e2abcc1884bf0a76bb32aba87993"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.30.2/zedg-zh-cn-macos-x86_64-v1.30.2.dmg"
    sha256 "0fd9fa71a0fb5c8f13c63d94efb30281d774c7d649cd66095b682a1934fa0d76"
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
