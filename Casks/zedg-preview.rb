cask "zedg-preview" do
  version "1.33.0-pre"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.33.0-pre/zedg-zh-cn-macos-aarch64-v1.33.0-pre.dmg"
    sha256 "cb10fe52036e5ca1a0dcbef427673c6d52974f30bd11968d521c687bafa9f1af"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.33.0-pre/zedg-zh-cn-macos-x86_64-v1.33.0-pre.dmg"
    sha256 "155991435ab9d2813a95759ecec7e9a961daa3ff26e6a3040477d6de4ac6c2f8"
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
