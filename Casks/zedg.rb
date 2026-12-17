cask "zedg" do
  version "1.33.0.1"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.33.0.1/zedg-zh-cn-macos-aarch64-v1.33.0.dmg"
    sha256 "1529b3d7313504c2b8b620352b05b9313dca6085f5c40deb40dcfde82c6e2da8"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.33.0.1/zedg-zh-cn-macos-x86_64-v1.33.0.dmg"
    sha256 "91891c5f94aed8e28f9ab33d7d54d4e54eabd15e18a70c9061643e2abe1bfc11"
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
