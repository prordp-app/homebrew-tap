cask "prordp" do
  version "1.0.0"
  sha256 "725bff88ac4319f166bd313e911fb102dc0dbf5303f2a0c1ea07d595634159bf"

  url "https://github.com/prordp-app/release/releases/download/v#{version}/ProRDP-#{version}.dmg"
  name "ProRDP"
  desc "RDP server for Windows Remote Desktop clients"
  homepage "https://prordp.app"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: ">= :sequoia"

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
