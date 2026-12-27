# auto-update: enabled=true repo=happycola233/tchMaterial-parser arm=tchMaterial-parser-mac-arm64.zip intel=tchMaterial-parser-mac-x64.zip
cask "luvx-tchmaterial-parser" do
  arch arm: "arm64", intel: "x64"

  version "4.5"
  sha256 arm:   "0e161f919d398aa4df4b6eb64999d193822ab4a1c6a1a12047543b359cc34afd",
         intel: "90f55747d49790cb3fe94b7593514479f3116e86ad2e94cef5967a3fc096f778"

  url "https://gh-proxy.org/https://github.com/happycola233/tchMaterial-parser/releases/download/v#{version}/tchMaterial-parser-mac-#{arch}.zip"
  name "tchMaterial-parser"
  desc "国家中小学智慧教育平台 电子课本下载工具，帮助您从智慧教育平台中获取电子课本的 PDF 文件网址并进行下载，让您更方便地获取课本内容。"
  homepage "https://github.com/happycola233/tchMaterial-parser"

  depends_on :macos

  app "tchMaterial-parser.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/tchMaterial-parser.app"]
  end
end
