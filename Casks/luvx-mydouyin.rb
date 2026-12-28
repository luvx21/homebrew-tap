# auto-update: enabled=true
cask "luvx-mydouyin" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.43"
  sha256 arm:   "1cbc1236434c27a11b9b878e3c5ad9b11810851c6e9ca31fc50333d4b4efae38",
         intel: "c1585fe88fa1ea85ef233ff7ea8aa423057b775a513b6810dcda29510f11580e"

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
