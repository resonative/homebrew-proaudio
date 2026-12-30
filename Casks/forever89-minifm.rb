cask "forever89-minifm" do
  version "1.0.3"
  sha256 "026c14d64c9a48e1ae0ef21f178f9d6cfc56c02f16bd426662bd560b8ebd796c"

  url "https://forever89.studio/files/miniFM_v#{version.dots_to_underscores}_Mac.zip"
  name "Forever89 miniFM"
  desc "FM Synth"
  homepage "https://forever89.studio/minifm/"

  livecheck do
    url "https://forever89.studio/downloads"
    regex(/.*?miniFM[._-]v(\d+(?:[._]\d+)+)_Mac\.zip/i)
  end

  auto_updates false
  depends_on :macos

  pkg "miniFM_v#{version.dots_to_underscores}_Mac.pkg"

  uninstall pkgutil: "miniFM.*.pkg"
end
