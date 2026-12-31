cask "wing-edit" do
  version "3.3.4"
  sha256 "fa55d520fe4099e041ecbcfafb036c4dd143b83c7075e2404ef2a3b2b27dd6b9"
       
  url "https://cdn-media.empowertribe.com/42539dcf2febac0f69ee908fcfdfda01/Wing-Edit_MAC_#{version}.zip"
       
  name "WING-Edit"
  desc "Behringer WING Console editor"
  homepage "https://www.behringer.com/en/products/0603-AFC"

  livecheck do
    url "https://www.behringer.com/en/products/0603-AFC?tab=downloads"
    regex(/href=.*?Wing-Edit_MAC_(\d+(?:.\d+)*)\.zip/i)
  end

  depends_on :macos

  app "WING-Edit.app"

  uninstall quit: "com.Musictribe.WINGEdit"

  zap delete: "~/Library/WingEdit/persistent_data_file.txt"
end
