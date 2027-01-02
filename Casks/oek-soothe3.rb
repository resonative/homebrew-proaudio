cask "oek-soothe3" do
  version "1.1.2"
  sha256 "72564355ddd7a5a269778ecbd6e2ba117123a6ce5c7b2135fb28f95caba5837e"

  url "https://oeksound.ams3.cdn.digitaloceanspaces.com/soothe3_v#{version}_macos.pkg"
  name "oeksound soothe3"
  desc "Dynamic resonance supressor"
  homepage "https://oeksound.com/plugins/soothe3/"

  livecheck do
    url "https://oeksound.com/plugins/soothe3/"
    regex(/href=.*?soothe3_v(\d+(?:\.\d+)+)_macos\.pkg/)
  end

  auto_updates false
  depends_on :macos

  pkg "soothe3_v#{version}_macos.pkg"

  uninstall pkgutil: "com.oeksound.soothe3.*"

  zap trash: "/Library/Application Support/oeksound/soothe3/config.xml"
end
