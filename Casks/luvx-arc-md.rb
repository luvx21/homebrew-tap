# auto-update: enabled=true repo=Ciao1019/ArcMD arm=arcmd-#{version}-arm64.dmg intel=arcmd-#{version}-amd64.dmg
cask "luvx-arc-md" do
  arch arm: "arm64", intel: "amd64"

  version "1.0.0"
  sha256 arm:   "3ff53ca7f986617edf6394e54e6a420f7b089fdfb829ec02ab8e907be28f8c73",
         intel: "b186cdd44cb2066bd917c2471f32a1b5c86c249102c682e8ee45fb1b7a8be82d"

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
