cask "d16-godfazer" do
  version "1.2.3"
  sha256 "6d5bc4586dfffeb831934b3d2e3c90a979d74b855d723a8756c3aa6e66454d5a"

  url "https://cdn.d16.pl/installers/Godfazer/Godfazer-#{version}.dmg"
  name "D16 Group Godfazer"
  desc "Modulation effects"
  homepage "https://d16.pl/godfazer"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Godfazer/Godfazer-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Godfazer - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.godfazer",
              "com.d16group.pkg.godfazer-*",
            ],
            delete:  "~/Library/Caches/Godfazer/"

  zap trash: "~/Library/Application Support/D16 Group/Godfazer/"
  # Will erase user presets and activation
end
