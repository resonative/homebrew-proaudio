cask "d16-redoptor" do
  version "2.2.2"
  sha256 "be011f615fadb08f4f659964fcb488e5d1d8c39310a24eeebfb19a68a4d8b322"

  url "https://cdn.d16.pl/installers/Redoptor2/Redoptor2-#{version}.dmg"
  name "D16 Group Redoptor 2"
  desc "Tube distortion"
  homepage "https://d16.pl/redoptor2"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Redoptor2/Redoptor2-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Redoptor 2 - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.redoptor2",
              "com.d16group.pkg.redoptor2-*",
            ],
            delete:  "~/Library/Caches/Redophor2/"

  zap trash: "~/Library/Application Support/D16 Group/Redophor 2/"
  # Will erase user presets and activation
end
