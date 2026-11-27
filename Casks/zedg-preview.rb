cask "zedg-preview" do
  version "1.31.0-pre"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.31.0-pre/zedg-zh-cn-macos-aarch64-v1.31.0-pre.dmg"
    sha256 "79b366be06a414dff885a655487d53a8aece0d18fc327e9f216b0bdb62277337"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.31.0-pre/zedg-zh-cn-macos-x86_64-v1.31.0-pre.dmg"
    sha256 "7735bc18bd1819354b98278126e5de50586ff54dd2e3309f3c6ffda410e189dc"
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
