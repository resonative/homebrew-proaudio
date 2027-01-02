cask "d16-decimort" do
  version "2.3.2"
  sha256 "bdd8597a745e49a78bfe40f59c46d1ab5dd600b989b6215ee516de50a7942d58"

  url "https://cdn.d16.pl/installers/Decimort2/Decimort2-#{version}.dmg"
  name "D16 Group Decimort 2"
  desc "Bit crusher"
  homepage "https://d16.pl/decimort2"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Decimort2/Decimort2-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Decimort 2 - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.decimort2",
              "com.d16group.pkg.decimort2-*",
            ],
            delete:  "~/Library/Caches/Decimort2/"

  zap trash: "~/Library/Application Support/D16 Group/Decimort 2/"
  # Will erase user presets and activation
end
