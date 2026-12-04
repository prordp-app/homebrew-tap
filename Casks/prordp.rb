cask "prordp" do
  version "1.0.1"
  sha256 "43f67aa6afe5ca40eda62c3c764f5f002f83b2dfc9bcfcd33ad1db5e4998030b"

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
