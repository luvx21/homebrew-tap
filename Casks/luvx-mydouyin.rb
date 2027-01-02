# auto-update: enabled=true
cask "luvx-mydouyin" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.49"
  sha256 arm:   "ace48b931918088ab28b266c07feed22ae572a59ae7b1d00c413352a84f47df3",
         intel: "11766af45cae6ae30c7ef5ba405dd53cbfa16fbb04c9c088ed84fa6eb006e70c"

  url "https://gh-proxy.org/https://github.com/margbug01/MyDouyin/releases/download/v#{version}/mydouyin-#{version}-#{arch}.dmg"
  name "MyDouyin"
  desc "MyDouyin A/An/The 开头、不以英文句点结尾、不写平台名）"
  homepage "https://github.com/margbug01/MyDouyin"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "MyDouyin.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/MyDouyin.app"]
  end

  zap trash: [
  ]
end
