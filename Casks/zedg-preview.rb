cask "zedg-preview" do
  version "1.34.0-pre.1"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.1/zedg-zh-cn-macos-aarch64-v1.34.0-pre.dmg"
    sha256 "75e1d6df85fa28a877a1bcb4f2cc00bcc5b542d157aadfe9b0604966277ff8fb"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.1/zedg-zh-cn-macos-x86_64-v1.34.0-pre.dmg"
    sha256 "dcd03c73be851a52f6c9e5a51611234c84b845bf32162f553b495fd9f239656c"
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
