# auto-update: enabled=true repo=Licoy/sshyard arm=sshyard-#{version}-arm64.dmg intel=sshyard-#{version}-amd64.dmg
cask "luvx-sshyard" do
  arch arm: "arm64", intel: "amd64"

  version "1.20.1"
  sha256 arm:   "7d7f57b45e4f7ba5f2d5b84ba050684c6ea944582fbb5881382443f2fd133540",
         intel: "f0211a570ee7d1144bb1a56eed34ee7cb2bd7095d0e3dd1b37f019aa941054eb"

  url "https://gh-proxy.org/https://github.com/Licoy/sshyard/releases/download/v#{version}/sshyard-#{version}-#{arch}.dmg"
  name "SShYard"
  desc "一款跨平台桌面 SSH / SFTP 客户端，支持 macOS、Windows 和 Linux，搭配 AI Agent以及更多工具帮助您提升效率"
  homepage "https://github.com/Licoy/sshyard"

  depends_on :macos

  app "SShYard.app"

  zap trash: "~/Library/Application Support/SSHYard"
end
