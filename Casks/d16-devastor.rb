cask "d16-devastor" do
  version "2.3.2"
  sha256 "a5a66b8ddb60f55d2f97081dc193dbf1d4fc9f5181c567844176458f6671b434"

  url "https://cdn.d16.pl/installers/Devastor2/Devastor2-#{version}.dmg"
  name "D16 Group Devastor 2"
  desc "Multi-band distortion"
  homepage "https://d16.pl/devastor2"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Devastor2/Devastor2-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Devastor 2 - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.devastor2",
              "com.d16group.pkg.devastor2-*",
            ],
            delete:  "~/Library/Caches/Devastor2/"

  zap trash: "~/Library/Application Support/D16 Group/Devastor 2/"
  # Will erase user presets and activation
end
