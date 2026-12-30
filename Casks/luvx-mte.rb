# auto-update: enabled=true
cask "luvx-mte" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.7"
  sha256 arm:   "7d224d564712dcab47a133fabbaa29ab03299e8a1b8dda67ac996429553e7391",
         intel: "1881106d8a50765a5a282a11ab10af896c450eb42be1cfb1ba4a516c567563cf"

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
