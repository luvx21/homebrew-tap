cask "uniterm" do
  arch arm: "arm64", intel: "amd64"

  version "2.4.0"
  sha256 arm: "a9ca5e08eb48f636f580ff43497dcdff74804244827a6bb2ab604356e10412f1",
         intel: "ecaf24298aaf6252a0e7d732818d327178dd4233f5fd9600a60a2ba11e294d9d"

  url "https://gh-proxy.org/https://github.com/ys-ll/uniterm/releases/download/v#{version}/uniterm-darwin-#{arch}-v#{version}.dmg"
  name "uniTerm"
  desc "Lightweight all-in-one terminal emulator with built-in AI Agent"
  homepage "https://uniterm.net"

  app "uniTerm.app"
end
