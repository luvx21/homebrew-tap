# auto-update: enabled=true
cask "luvx-mydouyin" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.48"
  sha256 arm:   "74d12459b81e4f7e599913ae32074ed4feb24197af7f2d5123b61d3dde69767c",
         intel: "41f851e0349b010fbabaf5cae4487c26ec1267eb0de0faea0f21001bbe25905e"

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
