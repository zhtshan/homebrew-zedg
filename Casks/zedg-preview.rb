cask "zedg-preview" do
  version "1.34.0-pre"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre/zedg-zh-cn-macos-aarch64-v1.34.0-pre.dmg"
    sha256 "85e44a4fc6e7b48f21fb025e6d5acc9af228636ba498aa9d8e5881234045e43a"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre/zedg-zh-cn-macos-x86_64-v1.34.0-pre.dmg"
    sha256 "55ac3dc79079aa0a62cbf32f2a4bcc349208ee1aaa691dfa7e9a4ff385536d54"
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
