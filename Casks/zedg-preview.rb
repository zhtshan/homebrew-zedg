cask "zedg-preview" do
  version "1.34.0-pre.3"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.3/zedg-zh-cn-macos-aarch64-v1.34.0-pre.dmg"
    sha256 "bd4fb6eb7f0dcde4f9e348395db78f2f396fb87e5c1f6daec4347e1df6e57cf7"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.3/zedg-zh-cn-macos-x86_64-v1.34.0-pre.dmg"
    sha256 "ac85e12ad3125fc5d0d74ded11cc364dbb12c487296c62672c5804e916009903"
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
