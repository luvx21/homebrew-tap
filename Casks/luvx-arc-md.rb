# auto-update: enabled=true repo=Ciao1019/ArcMD arm=arcmd-#{version}-arm64.dmg intel=arcmd-#{version}-amd64.dmg
cask "luvx-arc-md" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.2"
  sha256 arm:   "a44ebdd4dd45567a7985783ba82035121d25fab60f8f68fb68c4c22f13f05be3",
         intel: "b2adb9ff90da21e73c1abee68ad01e19277871e2c13699129605780530fab4ae"

  url "https://gh-proxy.org/https://github.com/Ciao1019/ArcMD/releases/download/v#{version}/arcmd-#{version}-#{arch}.dmg"
  name "ArcMD"
  desc "MyGo写的markdown编辑器. 支持白板, 类Notion数据库, 导图"
  homepage "https://github.com/Ciao1019/ArcMD"

  depends_on :macos

  app "ArcMD.app"
  binary "#{appdir}/ArcMD.app/Contents/MacOS/ArcMD", target: "arcmd"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/ArcMD.app"]
  end

  zap trash: [
    "~/.arcmd",
    "~/Library/Application Support/ArcMD",
    "~/Library/Caches/com.cizai.arcmd",
    "~/Library/Preferences/com.cizai.arcmd.plist",
    "~/Library/Saved Application State/com.cizai.arcmd.savedState",
  ]
end
