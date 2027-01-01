cask "dsoniq-realphones" do
  version "2.3.3"
  sha256 "f9a2915da32e05a8b0b3a403513f6f709a33144a077d8f055a0700cff78b8ddb"

  url "https://download.dsoniq.com/Realphones/Realphones_installer_mac_#{version}.dmg"
  name "dSONIQ Realphones"
  desc "Acoustic simulation for headphones"
  homepage "https://www.dsoniq.com/"

  livecheck do
  	url "https://download.dsoniq.com/Realphones/version2_download.txt"
    regex(/(\d+(?:\.\d+)+)/i)
  end

  auto_updates false
  depends_on :macos

  pkg "Install.pkg"

  uninstall launchctl: "com.dSONIQ.Realphones.XPCHelper",
            quit:      "com.dSONIQ.Realphones",
            pkgutil:   "com.dsoniq.pkg.Realphones*"

  zap delete: "~/Library/Application Support/dSONIQ/Realphones/"
end
