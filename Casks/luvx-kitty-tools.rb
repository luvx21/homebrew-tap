# auto-update: enabled=true repo=YyAdnBug/kitty-tools arm=Kitty.Tools_#{version}_arm64.dmg intel=Kitty.Tools_#{version}_x86_64.dmg
cask "luvx-kitty-tools" do
  arch arm: "arm64", intel: "x86_64"

  version "0.12.0"
  sha256 arm:   "2075619fb3a74c60cc8b13170e1b885f32ad882bd9071783f2a4ec0aac21ef9a",
         intel: "5e27cccc0a48dcc81964deb4b0d4b24250f6e7cf47e15c58513aa95ef28e0848"

  url "https://gh-proxy.org/https://github.com/YyAdnBug/kitty-tools/releases/download/macos-v#{version}/Kitty.Tools_#{version}_#{arch}.dmg"
  name "kitty-tools"
  desc "原生跨平台桌面效率工具：剪贴板历史、应用启动器、翻译、截图、录屏和录音，九样工具都住在菜单栏里，用快捷键随叫随到"
  homepage "https://github.com/YyAdnBug/kitty-tools"

  depends_on :macos

  app "Kitty Tools.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Kitty Tools.app"]
  end
end
