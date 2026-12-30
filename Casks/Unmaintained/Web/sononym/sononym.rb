cask "sononym" do
  version "1.6.18"

  on_arm do
    sha256 "898c0df23ae97abfc9d2bd715c0391a135ba7834479939f33c5d7795241f73a8"

    url "https://www.sononym.net/download/Sononym-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "e37a8df5648c51c1b5cd693b36a2c427f5a3b7dd609716fe4a30c2c1422ba477"

    url "https://www.sononym.net/download/Sononym-#{version}.dmg"
  end

  name "Sononym"
  desc "Audio sample manager"
  homepage "https://www.sononym.net/"

  livecheck do
    url "https://www.sononym.net/download/"
    regex(/href=.*?Sononym[._-](\d+(?:\.\d+)+).*?\.dmg/i)
  end

  auto_updates false
  depends_on :macos

  app "Sononym.app"

  uninstall quit:   "com.sononym.sononym",
            delete: "~/Library/Saved Application State/com.sononym.sononym.savedState/"

  zap trash: [
    "~/Library/Application Support/Sononym/",
    "~/Library/Logs/Sononym Crawler.log",
    "~/Library/Logs/Sononym/",
    "~/Library/Preferences/com.sononym.sononym.plist",
  ]
end
