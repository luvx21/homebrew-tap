# auto-update: enabled=true
cask "luvx-lx-music-am" do
  arch arm: "aarch64", intel: "x64"

  version "0.1.9"
  sha256 arm:   "858c70968d28157b8b019afbc67f3844d6e6aee30d7be8a0fa24ba0b453d072c",
         intel: "80e8829d96f9ec427629b0a8cce0b95db1cb1550fb22f310480ebceab5cbdc3b"

  url "https://gh-proxy.org/https://github.com/xiehuanyi/lx-music-am/releases/download/v#{version}/LX.Music.AM_#{version}_#{arch}.dmg"
  name "LX Music AM"
  desc "Apple Music 风格的洛雪音乐客户端 · Rust + Tauri 2 · macOS / Windows / Linux"
  homepage "xiehuanyi/lx-music-am"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "LX Music AM.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/LX Music AM.app"]
  end

  zap trash: [
  ]
end
