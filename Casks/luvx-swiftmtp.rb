# auto-update: enabled=true repo=Neighbor-Z/SwiftMTP arm=SwiftMTP-#{version}.dmg intel=SwiftMTP-#{version}.dmg
cask "luvx-swiftmtp" do
  version "1.4.0"
  sha256 "fc4fa2b33425c6298ac165c94fa35c1d8f413d0012d7a99439272b2034eee7dc"

  url "https://gh-proxy.org/https://github.com/Neighbor-Z/SwiftMTP/releases/download/v#{version}/SwiftMTP-#{version}.dmg"
  name "SwiftMTP"
  desc "Android File Transfer tool with AI supercharged"
  homepage "https://github.com/Neighbor-Z/SwiftMTP"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "SwiftMTP.app"
  binary "#{appdir}/SwiftMTP.app/Contents/MacOS/SwiftMTP", target: "SwiftMTP"
end
