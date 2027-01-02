cask "d16-antresol" do
  version "1.4.1"
  sha256 "0d11d174c35bb3d8cc3be4aeb50d96acf7eb3fce567e885653d6cbeda31fe19e"

  url "https://cdn.d16.pl/installers/Antresol/Antresol-#{version}.dmg"
  name "D16 Group Antresol"
  desc "BBD stereo flanger"
  homepage "https://d16.pl/antresol"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Antresol/Antresol-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Antresol - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.antresol",
              "com.d16group.pkg.antresol-*",
            ],
            delete:  "~/Library/Caches/Antresol/"

  zap trash: "~/Library/Application Support/D16 Group/Antresol/"
  # Will erase user presets and activation
end
