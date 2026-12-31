cask "auracle-x" do

  version "2.6.0"
  sha256  "beb3dd3084c82a63c1440c513e61ef8d4d9efe98fb926a03da9f09934e400c22"

  url "https://cdn.iconnectivity.com/software/AuracleX#{version}.dmg"
  name "iConnectivity Auracle X"
  desc "Manager for iConnectivity MIDI interfaces"
  homepage "https://www.iconnectivity.com/auracle-x-series"

  livecheck do
    url "https://cdn.iconnectivity.com/maccast.xml"
    strategy :sparkle, &:version
  end

  auto_updates true

  app "Auracle X.app"

  uninstall quit:   "com.iconnectivity.auracle",
            delete: [
              "~/Library/Caches/com.iconnectivty.auracle",
              "~/Library/HTTPStorages/com.iconnectivity.auracle",
            ]

  zap trash: [
    "~/Library/Application Support/Auracle X",
    "~/Library/Logs/Auracle X_debug.log",
    "~/Library/Preferences/com.iconnectivity.auracle.plist",
  ]
end
