cask "oek-bloom" do
  version "1.2.2"
  sha256 "6555757a2f6a073a5cb2d0854ec51e4bfb0ad693d44bbed093c4a4bda39aac1c"

  url "https://oeksound.ams3.cdn.digitaloceanspaces.com/bloom_v#{version}_macos.pkg"
  name "oeksound bloom"
  desc "Adaptive tone shaper"
  homepage "https://oeksound.com/plugins/bloom/"

  livecheck do
    url "https://oeksound.com/plugins/bloom/"
    regex(/href=.*?bloom_v(\d+(?:\.\d+)+)_macos\.pkg/)
  end

  auto_updates false
  depends_on :macos

  pkg "bloom_v#{version}_macos.pkg"

  uninstall pkgutil: "com.oeksound.bloom.*"

  zap trash: "~/Library/Application Support/oeksound/bloom/config.json"
end
