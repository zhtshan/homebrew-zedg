cask "zedg" do
  version "1.33.0"

  on_arm do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.33.0/zedg-zh-cn-macos-aarch64-v1.33.0.dmg"
    sha256 "9f7c4019820be9a4962c756a2a4aeb973b27f381b04740af2719f05bc8b86b93"
  end
  on_intel do
    url "https://github.com/zhtshan/zed-globalization/releases/download/v1.33.0/zedg-zh-cn-macos-x86_64-v1.33.0.dmg"
    sha256 "df3df6524082afae330b9ac7257fcf3efd790bcd878e13949004a92a72dd8cb0"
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
