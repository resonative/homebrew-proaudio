cask "d16-punchbox" do
  version "2.1.6"
  sha256 "1c8a36fd94e43417017bae1c642b4fd75306ed83f84d83359769ef7ec89031ec"

  url "https://cdn.d16.pl/installers/PunchBox2/PunchBox2-#{version}.dmg"
  name "D16 Group PunchBox 2"
  desc "Bass drum synthesizer"
  homepage "https://d16.pl/punchbox"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Punchbox2/Punchbox2-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Punchbox 2 - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.punchbox2",
              "com.d16group.pkg.punchbox2-*",
            ],
            delete:  "~/Library/Caches/PunchBox 2/"

  zap trash: "~/Library/Application Support/D16 Group/PunchBox 2/"
  # Will erase user presets and activation
end
