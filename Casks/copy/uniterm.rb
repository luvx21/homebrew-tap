cask "uniterm" do
  arch arm: "arm64", intel: "amd64"

  version "2.3.1"
  sha256 arm: "a2b59a25ddeddb76413194fd14acce104fd6ae88a52f4ad0d90aa99752a46ac0",
         intel: "ecaf24298aaf6252a0e7d732818d327178dd4233f5fd9600a60a2ba11e294d9d"

  url "https://gh-proxy.org/https://github.com/ys-ll/uniterm/releases/download/v#{version}/uniterm-darwin-#{arch}-v#{version}.dmg"
  name "uniTerm"
  desc "Lightweight all-in-one terminal emulator with built-in AI Agent"
  homepage "https://uniterm.net"

  app "uniTerm.app"
end
