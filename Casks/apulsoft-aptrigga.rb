cask "apulsoft-aptrigga" do
  version "3.7.5"
  sha256 "9e1b1ec73512c85d5e27568e8d6053decd50f0029d1b6cbeb21a58e183864377"

  url "https://apulsoft.ch/aptrigga3/aptrigga3-mac-#{version.dots_to_hyphens}.pkg"
  name "apulSoft apTrigga3"
  desc "Real-time transient detection sample replacement trigger"
  homepage "https://apulsoft.ch/aptrigga3/"

  livecheck do
    url "https://apulsoft.ch/fxbundle/"
    regex(/href=.*?aptrigga3-mac-(\d+(?:-\d+)+)\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "aptrigga3-mac-#{version.dots_to_hyphens}.pkg"

  uninstall pkgutil: "ch.apulSoft.pkg.apTrigga3-*"

  zap trash: "~/Library/Application Support/apulSoft/ch.apulSoft.apTrigga3/"
end
