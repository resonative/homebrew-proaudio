cask "tdr-collector" do
  version "1.1.0"
  sha256 "2914ecea177e748fa287122b90ef0ca143dc0adfba01ec22afd0761598a5716a"

  url "https://www.tokyodawn.net/labs/Collector/#{version}/TDR%20Collector%20Mac.zip"
  name "TDR Collector"
  desc "Tokyo Dawn Labs software manager"
  homepage "https://www.tokyodawn.net/tdr-collector/"

  livecheck do
    url "https://www.tokyodawn.net/tdr-collector/"
    regex(%r{href=.*?Collector/v?(\d+(?:\.\d+)+)/TDR(%20|\s)Collector(%20|\s)Mac\.zip}i)
  end

  auto_updates true
  depends_on :macos

  pkg "TDR Collector.pkg"

  uninstall quit:    "com.TokyoDawnLabs.TDRCollector",
            pkgutil: "com.TokyoDawnLabs.TDRCollector",
            delete:  [
              "~/Library/Caches/com.TokyoDawnLabs.TDRCollector/",
              "~/Library/HTTPStorages/com.TokyoDawnLabs.TDRCollector/",
            ]

  zap trash: "~/Library/Tokyo Dawn Labs/TDR Collector/"
end
