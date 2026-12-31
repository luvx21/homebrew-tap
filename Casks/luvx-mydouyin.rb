# auto-update: enabled=true
cask "luvx-mydouyin" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.47"
  sha256 arm:   "dabf67a09515d02a1f21659917e3df8cdf2bdb52be919627b17972b1482b1df2",
         intel: "c78185cde2a5b4b72346df6c74386de634bbf4bfe33d02e8c7b439f8606bf64d"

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
