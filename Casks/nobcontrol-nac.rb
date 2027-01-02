cask "nobcontrol-nac" do
  version "0.6.5"

  on_arm do
    sha256 "790c70d2d7bce6b173830c11dd39fc6be4ae561b72fe0f1031b3de7d323c417e"

    url "https://github.com/nobcontrol/nac/releases/download/v#{version}/nAc-#{version}-arm64.dmg"
  end
  on_intel do
    sha256 "e973aba98a134d69ed6d357dc8fcb735c707fb705ba9f8f8bdb4fb7448cc2f18"

    url "https://github.com/nobcontrol/nac/releases/download/v#{version}/nAc-#{version}.dmg"
  end

  name "nOb Assignment center"
  desc "Companion software for nOb Contorl"
  homepage "https://www.nobcontrol.com/nac"

  livecheck do
    url "https://github.com/nobcontrol/nac/"
    strategy :github_latest
  end

  auto_updates false
  depends_on :macos

  app "nAc.app"

  uninstall quit:   "com.nobcontrol.nac",
            delete: "~/Library/Saved Application State/com.nobcontrol.nac.savedState/"

  zap trash: [
    "~/Library/Application Support/nac",
    "~/Library/Preferences/com.nobcontrol.nac.plist",
  ]
end
