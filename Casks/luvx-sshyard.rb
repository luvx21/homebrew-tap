# auto-update: enabled=true repo=Licoy/sshyard arm=sshyard-#{version}-arm64.dmg intel=sshyard-#{version}-amd64.dmg
cask "luvx-sshyard" do
  arch arm: "arm64", intel: "amd64"

  version "1.20.0"
  sha256 arm:   "8802c86f00fded4d199567ca99985f93b61d07bc8c51fe49c092ee8d62e27e37",
         intel: "2af5dcf30fb80c4bd3da8fb9bdab7770bb199bec6c7de5884fff905501a64cc0"

  url "https://gh-proxy.org/https://github.com/Licoy/sshyard/releases/download/v#{version}/sshyard-#{version}-#{arch}.dmg"
  name "SShYard"
  desc "一款跨平台桌面 SSH / SFTP 客户端，支持 macOS、Windows 和 Linux，搭配 AI Agent以及更多工具帮助您提升效率"
  homepage "https://github.com/Licoy/sshyard"

  depends_on :macos

  app "SShYard.app"

  zap trash: "~/Library/Application Support/SSHYard"
end
