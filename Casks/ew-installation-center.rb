cask "ew-installation-center" do
  version "2.0.0"
  sha256  "9682682d87a29b5daa28379e4dd311101c36e7ec9869d76b6ffa67ade796f5bf"

  url "https://software.soundsonline.com/Products/IC/IC_#{version}_Mac.zip"
  name "East West EW Installation Center"
  desc "Product manager/downloader for East West (Soundsonline) instruments"
  homepage "https://www.soundsonline.com/support/updates"

  livecheck do
    url "https://www.soundsonline.com/support/updates"
    regex(/.*?IC[._-](\d+(?:[._]\d+)+)_Mac\.zip/i)
  end

  auto_updates true
  depends_on :macos

  pkg "EW Installation Center-#{version}.pkg"

  postflight_steps do
    # Exit app after it automatically launches
    terminate_process "com.eastwest.installer.NewMain",
                      match: :full,
                      attempts: 3
  end

  uninstall pkgutil: "com.eastwest.pkg.installationcenter"
end
