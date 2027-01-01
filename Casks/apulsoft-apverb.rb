cask "apulsoft-apverb" do
  version "1.2.6"
  sha256 "00c11c7e2e28d0663b6afc429c6a837146629e8bf813cd12c9755ef74153c541"

  url "https://apulsoft.ch/apverb/apverb-mac-#{version.dots_to_hyphens}.pkg"
  name "apulSoft apVerb"
  desc "Smooth algorithmic reverb"
  homepage "https://apulsoft.ch/apverb/"

  livecheck do
    url "https://apulsoft.ch/fxbundle/"
    regex(/href=.*?apverb-mac-(\d+(?:-\d+)+)\.pkg/i)
  end

  auto_updates false
  depends_on :macos

  pkg "apverb-mac-#{version.dots_to_hyphens}.pkg"

  uninstall pkgutil: "ch.apulSoft.pkg.apVerb-*"

  zap trash: "~/Library/Application Support/apulSoft/ch.apulSoft.apVerb/"
end
