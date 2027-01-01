cask "apulsoft-splits" do
  version "1.1.3"
  sha256 "6f0ed1058ef6b938f012c7226072c7d453549a6975af82214e239d5ec96c7e39"

  url "https://www.apulsoft.ch/splits/splits-mac-#{version.dots_to_hyphens}.pkg"
  name "apulSoft splitS"
  desc "Sibilances dyanmic splitter"
  homepage "https://www.apulsoft.ch/splits/"

  livecheck do
    url "https://apulsoft.ch/splits/"
    regex(/href=.*?splits-mac-(\d+(?:-\d+)+)\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "splits-mac-#{version.dots_to_hyphens}.pkg"

  uninstall pkgutil: "ch.apulSoft.pkg.splitS-*"

  zap trash: "~/Library/Application Support/apulSoft/ch.apulSoft.splitS/"
end
