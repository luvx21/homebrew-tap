# auto-update: enabled=true repo=Licoy/sshyard arm=sshyard-#{version}-arm64.dmg intel=sshyard-#{version}-amd64.dmg
cask "luvx-sshyard" do
  arch arm: "arm64", intel: "amd64"

  version "1.20.2"
  sha256 arm:   "fa4fcf39e5d2166079bcdd3563dd75270b4d7e50d0d41d5bef2dbaff78c5b209",
         intel: "2dcf376dde85269c8f9cda082e1aa86fdff3c14a88648841fdd6f0b755d75eff"

  url "https://gh-proxy.org/https://github.com/Licoy/sshyard/releases/download/v#{version}/sshyard-#{version}-#{arch}.dmg"
  name "SShYard"
  desc "一款跨平台桌面 SSH / SFTP 客户端，支持 macOS、Windows 和 Linux，搭配 AI Agent以及更多工具帮助您提升效率"
  homepage "https://github.com/Licoy/sshyard"

  depends_on :macos

  app "SShYard.app"

  zap trash: "~/Library/Application Support/SSHYard"
end
