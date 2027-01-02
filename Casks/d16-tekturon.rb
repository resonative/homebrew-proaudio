cask "d16-tekturon" do
  version "1.2.2"
  sha256 "68a3f9234e485601e49e862fc4394c09582383fd87631c9ffbc66f784392dd36"

  url "https://cdn.d16.pl/installers/Tekturon/Tekturon-#{version}.dmg"
  name "D16 Group Tekturon"
  desc "Multi-tap sequenced delay"
  homepage "https://d16.pl/tekturon"

  livecheck do
    url "https://d16.pl/downloads"
    regex(%r{href=.*?Tekturon/Tekturon-(\d+(?:\.\d+)+)\.dmg})
  end

  auto_updates false
  depends_on :macos

  pkg "Tekturon - #{version}.pkg"

  uninstall pkgutil: [
              "com.d16group.pkg.tekturon",
              "com.d16group.pkg.tekturon-*",
            ],
            delete:  "~/Library/Caches/Tekturon/"

  zap trash: "~/Library/Application Support/D16 Group/Tekturon/"
  # Will erase user presets and activation
end
