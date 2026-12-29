# auto-update: enabled=true
cask "luvx-mini-paste" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm:   "92b01a76335a45d9d99778e4c8bc3198f2a04c04516af1e3afce6f822203536e",
         intel: "9a1fa9b81c95d5f3f06913c19f9f39bf6bbee0d542f737bf99ccaf4115db1155"

  url "https://gh-proxy.org/https://github.com/luvx21/mini-paste/releases/download/v#{version}/mini-paste-#{version}-darwin-#{arch}.tar.gz"
  name "Mini Paste"
  desc "Mini Paste"
  homepage "https://github.com/luvx21/mini-paste"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on :macos

  app "Mini Paste.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Mini Paste.app"]
  end

  zap trash: [
    "~/Library/Application Support/MiniPaste"
  ]
end
