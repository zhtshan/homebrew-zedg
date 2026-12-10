cask "zedg-preview" do
  version "1.32.0"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.32.0/zedg-zh-cn-macos-aarch64-v1.32.0.dmg"
    sha256 "32336f3fdae340adf5eda6e5c841f8d26f1453cb3d3c34ec12570c40ace2869e"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.32.0/zedg-zh-cn-macos-x86_64-v1.32.0.dmg"
    sha256 "0f013369ea62c25d39e201d460d50f9e87adcf41a56b45fce667cc1953c21d7b"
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
