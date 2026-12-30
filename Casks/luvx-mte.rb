# auto-update: enabled=true
cask "luvx-mte" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.8"
  sha256 arm:   "b69e2199d9d40d32384ab1fb784d2174067d0fbd9bbd68c0e180b77ad3c7b75d",
         intel: "db1c1118ecd915c5905e62a7a6e9080e7d231017fdb85adf49ca4bde4e9b3a2e"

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
