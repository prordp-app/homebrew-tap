cask "prordp" do
  version "1.1.1"
  sha256 "27fd80088594a9e4c874d2f0c2dba3c4d7048ab5e0d3742868569d4e2c9d4815"

  url "https://github.com/prordp-app/release/releases/download/v#{version}/ProRDP-#{version}.dmg"
  name "ProRDP"
  desc "RDP server for Windows Remote Desktop clients"
  homepage "https://prordp.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :sequoia

  app "ProRDP.app"

  # Launch at login is an SMAppService registration, which only the app itself can undo. There
  # is no login_item stanza: that removes System Events login items, which this is not.
  uninstall quit: "com.prordp.prordp"

  zap trash: [
    "~/Library/Application Support/ProRDP",
    "~/Library/Caches/com.prordp.prordp",
    "~/Library/HTTPStorages/com.prordp.prordp",
    "~/Library/Logs/ProRDP-diagnose.txt",
    "~/Library/Preferences/com.prordp.prordp.plist",
  ]
end
