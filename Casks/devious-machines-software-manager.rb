cask "devious-machines-software-manager" do
  version "1.4.0"
  sha256 "aa5565a2a6ec21ef37666b5038813819267da568240b7e2479c1b77bbbc706a0"

  url "https://deviousmachines.com/dm_builds/dmsm/Devious%20Machines%20Software%20Manager%20v#{version}%20Mac.dmg"
  name "Devious Machines Software Manager"
  desc "Devious Machines plugins install"
  homepage "https://deviousmachines.com/downloads/"

  livecheck do
    url "https://deviousmachines.com/downloads/"
    regex(/href=.*?Manager\s+v?(\d+(?:.\d+)*)\s+Mac\.dmg/i)
  end

  auto_updates true
  depends_on :macos

  app "Devious Machines Software Manager.app"

  uninstall launchctl: "com.deviousmachines.devioushelper",
            quit:      "com.deviousmachines.downloader",
            delete:    [
              "/Library/PrivilegedHelperTools/com.deviousmachines.devioushelper",
              "~/Library/Saved Application State/com.deviousmachines.downloader.savedState",
            ]

  zap delete: [
    "~/Library/Caches/com.deviousmachines.downloader/",
    "~/Library/Caches/Devious Machines Software Manager/",
    "~/Library/HTTPStorages/com.deviousmachines.downloader/",
  ]
end
