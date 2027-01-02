cask "d16-pulsatec" do
  version "1.2.1"
  sha256 "3189d4e6f930864caf70e2179825ab258bade778baf9c86c4c390d5744b3844e"

  url "https://cdn.d16.pl/installers/Pulsatec/Pulsatec-#{version}.dmg"
  name "D16 Pulsatec"
  desc "Pultec EQ emulation"
  homepage "https://d16.pl/pulsatec"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Pulsatec/Pulsatec-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Pulsatec - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.pulsatec",
              "com.d16group.pkg.pulsatec-*",
            ],
            delete:  "~/Library/Caches/Pulsatec/"

  zap trash: "~/Library/Application Support/D16 Group/Pulsatec/"
  # Will erase user presets and license key
end
