cask "zedg-preview" do
  version "1.34.0-pre.4"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.4/zedg-zh-cn-macos-aarch64-v1.34.0-pre.dmg"
    sha256 "d5fda53cc536ed09370dec204cf5e97bbf72691dad4cc94450e5b47cfb0c3496"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.34.0-pre.4/zedg-zh-cn-macos-x86_64-v1.34.0-pre.dmg"
    sha256 "89d32dc48f147a017aff3e42639b8b9326c5f98110367f0032f205851b1acf07"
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
