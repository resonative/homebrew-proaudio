cask "apulsoft-apqualizr" do
  version "2.7.8"
  sha256 "0744e33a7756cd1554fb21439edc582e3843767e8cb205ed70f4887e47105e37"

  url "https://apulsoft.ch/apqualizr2/apqualizr2-mac-#{version.dots_to_hyphens}.pkg"
  name "apulSoft apQualizr2"
  desc "Modular equalizer"
  homepage "https://apulsoft.ch/apqualizr2/"

  livecheck do
    url "https://apulsoft.ch/fxbundle/"
    regex(/href=.*?apqualizr2-mac-(\d+(?:-\d+)+)\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "apqualizr2-mac-#{version.dots_to_hyphens}.pkg"

  uninstall pkgutil: "ch.apulSoft.pkg.apQualizr2-*"

  zap trash: "~/Library/Application Support/apulSoft/ch.apulSoft.apQualizr2/"
end
