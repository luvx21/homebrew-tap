# auto-update: enabled=true repo=Ciao1019/ArcMD arm=arcmd-#{version}-arm64.dmg intel=arcmd-#{version}-amd64.dmg
cask "luvx-arc-md" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.4"
  sha256 arm:   "fd0ee568312d1a9acd9beb923b9309f4e1432d29321f2e507df3ad4dcee416d9",
         intel: "756c9d5d7d504e53e4b79bce0858df01b02c9120a270a2867b08a2267627df41"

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
