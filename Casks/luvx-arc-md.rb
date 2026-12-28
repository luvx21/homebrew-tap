# auto-update: enabled=true repo=Ciao1019/ArcMD arm=arcmd-#{version}-arm64.dmg intel=arcmd-#{version}-amd64.dmg
cask "luvx-arc-md" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.1"
  sha256 arm:   "56d0216e67c849fc6460e83b65d98ee5b1a47346f490e221d6368a60579ad4f3",
         intel: "ac683600fc9279c3268d534a58386b4e750c840de6644e253a5e2e5196e907e4"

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
