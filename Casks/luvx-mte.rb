# auto-update: enabled=true
cask "luvx-mte" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.9"
  sha256 arm:   "d22e58480de39f4e299e3c78b31f85cb57791e030d1a3639a456e46d3c30ea1d",
         intel: "0cc8a2f8744e8b67b8d57c0f1a9a388ceaf74a190642b70ef11832d57df270ea"

  url "https://gh-proxy.org/https://github.com/Open-Mte/Mte/releases/download/v#{version}/mte-#{version}-#{arch}.dmg"
  name "MTE"
  desc "一款基于 Go 构建的轻量级跨平台原生文本编辑器，集成 Git 和终端。"
  homepage "https://github.com/Open-Mte/Mte"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "MTE.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/MTE.app"]
  end

  zap trash: [
  ]
end
