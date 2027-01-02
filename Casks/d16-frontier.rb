cask "d16-frontier" do
  version "1.3.2"
  sha256 "cca224544c3c16007a65202ae68829824d0a9acb0336920caced4f0ccc8d9245"

  url "https://cdn.d16.pl/installers/Frontier/Frontier-#{version}.dmg"
  name "D16 Group Frontier"
  desc "Adaptive limiter"
  homepage "https://d16.pl/frontier"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Frontier/Frontier-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Frontier - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.frontier",
              "com.d16group.pkg.frontier-*",
            ],
            delete:  "~/Library/Caches/Frontier/"

  zap trash: "~/Library/Application Support/D16 Group/Frontier/"
  # Will erase user presets and activation
end
