cask "apulsoft-apunmask" do
  version "1.0.8"
  sha256 "12e66f9537cd067ac1c0eeadf12247a8d2b3f6675c90e119a05ba45ce78e456b"

  url "https://apulsoft.ch/apunmask/apunmask-mac-#{version.dots_to_hyphens}.pkg"
  name "apulSoft apUnmask"
  desc "Psychoacoustic mastering plugin"
  homepage "https://apulsoft.ch/apunmask/"

  livecheck do
    url "https://apulsoft.ch/fxbundle/"
    regex(/href=.*?apunmask-mac-(\d+(?:-\d+)+)\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "apunmask-mac-#{version.dots_to_hyphens}.pkg"

  uninstall pkgutil: "ch.apulSoft.pkg.apUnmask-*"

  zap trash: "~/Library/Application Support/apulSoft/ch.apulSoft.apUnmask/"
end
