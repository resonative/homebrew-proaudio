cask "gforce-installer" do
  version :latest
  sha256 :no_check

  url "https://gforcesoftware.com/gforce-installer-mac"
  name "GForce Installer"
  desc "GForce instrument and sound install manager"
  homepage "https://www.gforcesoftware.com/try-for-free/"

  depends_on :macos

  pkg "Double Click to Install.pkg"

  uninstall launchctl: "com.gforce.InstallHelper",
            quit:      "com.gforce.GForceInstaller",
            pkgutil:   [
              "com.GForce.GForceInstaller",
              "com.GForce.GForceInstallerFonts"
            ]
end
