# auto-update: enabled=true repo=clash-verge-rev/clash-verge-rev arm=Clash.Verge_#{version}_aarch64.dmg intel=Clash.Verge_#{version}_x64.dmg
cask "luvx-clash-verge" do
  arch arm: "aarch64", intel: "x64"

  version "2.6.0"
  sha256 arm:   "e0360833025103b036bd9b2f3480290f977046139e97f82926602da943c13bd4",
         intel: "bae56dc12ee370f5ed1871fe84dc9fba0a77b13edf75aaf367f0b9811baf57b5"

  url "https://gh-proxy.org/https://github.com/clash-verge-rev/clash-verge-rev/releases/download/v#{version}/Clash.Verge_#{version}_#{arch}.dmg"
  name "Clash Verge"
  desc "Modern GUI proxy client based on Tauri"
  homepage "https://github.com/clash-verge-rev/clash-verge-rev"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "Clash Verge.app"

  postflight_steps do
    run "/usr/bin/xattr",
        args: ["-dr", "com.apple.quarantine", "{{appdir}}/Clash Verge.app"]
  end

  zap trash: [
    "~/Library/Application Scripts/io.github.clash-verge-rev.clash-verge-rev",
    "~/Library/Application Support/io.github.clash-verge-rev.clash-verge-rev",
    "~/Library/Caches/io.github.clash-verge-rev.clash-verge-rev",
    "~/Library/Group Containers/io.github.clash-verge-rev.clash-verge-rev",
    "~/Library/WebKit/io.github.clash-verge-rev.clash-verge-rev",
  ]
end
