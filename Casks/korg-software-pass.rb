cask "korg-software-pass" do
  version :latest
  sha256 :no_check

  url "https://id.korg.com/redirect/korg-software-pass/mac"
  name "KORG Software Pass"
  desc "KORG Audio Plugin Manager"
  homepage "https://id.korg.com/static_pages/3"

  depends_on :macos

  pkg "KORG_Software_Pass Installer.pkg"

  uninstall quit:    "jp.co.korg.klchub",
            pkgutil: "jp.co.korg.pkg.korgsoftwarepass",
            delete:  "~/Library/Caches/jp.co.korg.klchub/"

  zap trash: "~/Library/Preferences/com.korg.activation.prefs"
end
