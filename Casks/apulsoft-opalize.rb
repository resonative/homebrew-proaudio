cask "apulsoft-opalize" do
  version "1.1.2"
  sha256 "452b28b8c5568fac58dbaa503752a22b9b13132c5829d9ec61c6a2c94426d05f"

  url "https://apulsoft.com/opalize/opalize-mac-#{version.dots_to_hyphens}.pkg"
  name "apulSoft Opalize"
  desc "Level independent saturator"
  homepage "https://apulsoft.com/opalize/"

  livecheck do
    url "https://apulsoft.ch/opalize/"
    regex(/href=.*?opalize-mac-(\d+(?:-\d+)+)\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "opalize-mac-#{version.dots_to_hyphens}.pkg"

  uninstall pkgutil: "ch.apulSoft.pkg.Opalize-*"

  zap trash: "~/Library/Application Support/apulSoft/ch.apulSoft.Opalize/"
end
