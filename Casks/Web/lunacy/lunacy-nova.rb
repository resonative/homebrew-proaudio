cask "lunacy-nova" do
  version :latest
  # sha256 "9b0bbaafeae385e2f67a00b44b892be4dff9d5c5926f9f66cad9bef6550420ee"
  sha256 :no_check

  url "https://nova.lunacy.audio/download/macos"
  name "Lunacy Audio Nova"
  desc "Instrument Platform"
  homepage "https://nova.lunacy.audio/"

  auto_updates false
  depends_on :macos

  rename "NOVA-Installer-v*.pkg", "NOVA-Installer.pkg"

  pkg "NOVA-Installer.pkg"

  uninstall pkgutil: "com.lunacy.audio.nova.*.pkg"

  zap trash: "~/Library/Application Support/audio.lunacy.nova"
end
