cask "madrona-labs-aaltoverb" do
  version "2.0.3"
  sha256 "21d56ab4fa91ee77fbda8223936b23e8c6a2ad761f3dae11e1df38bccea1518b"

  url "https://nyc3.digitaloceanspaces.com/madronalabs/installers/aaltoverb/Aaltoverb#{version}.pkg"
  name "Madrona Labs Aaltoverb"
  desc "Reverb plugin with smooth tweakability"
  homepage "https://www.madronalabs.com/products/aaltoverb"

  livecheck do
    url "https://www.madronalabs.com/products/aaltoverb"
    regex(/href=.*?Aaltoverb(\d+(?:\.\d+)+).*?\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "Aaltoverb#{version}.pkg"

  uninstall pkgutil: [
    "com.madronalabs.AaltoverbAU",
    "com.madronalabs.AaltoverbPatches",
    "com.madronalabs.AaltoverbVST3",
  ]
end
