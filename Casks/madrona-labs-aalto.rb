cask "madrona-labs-aalto" do
  version "2.0.3"
  sha256 "22e123d09cbb5f59ce028ed9b574b8b854daf9c3cd3d7623cd8e1c68c3603b80"

  url "https://nyc3.digitaloceanspaces.com/madronalabs/installers/aalto/Aalto#{version}.pkg"
  name "Madrona Labs Aalto 2"
  desc "Semi-modular synth plugin"
  homepage "https://www.madronalabs.com/products/aalto"

  livecheck do
    url "https://www.madronalabs.com/products/aalto"
    regex(/href=.*?Aalto(\d+(?:\.\d+)+).*?\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "Aalto#{version}.pkg"

  uninstall pkgutil: "com.madronalabs.Aalto2*"
end
