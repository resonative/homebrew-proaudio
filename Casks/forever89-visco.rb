cask "forever89-visco" do
  version "2.0.3"
  sha256 "103ed37f7047aeb525a4f39394f1cf5a61071efee2dffbb6d35e9add5b4fe3f8"

  url "https://forever89.studio/files/Visco_v#{version.dots_to_underscores}_Mac.pkg.zip"
  name "Forever89 Visco"
  desc "Sample modeling drum machine"
  homepage "https://forever89.studio/visco/"

  livecheck do
    url "https://forever89.studio/downloads"
    regex(/.*?Visco[._-]v(\d+(?:[._]\d+)+)_Mac\.pkg\.zip/i)
  end

  auto_updates false
  depends_on :macos

  pkg "Visco_v#{version.dots_to_underscores}_Mac.pkg"

  uninstall pkgutil: "Visco.*.pkg"
end
