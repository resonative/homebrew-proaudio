cask "pulsedownloader" do
  arch arm: "arm64", intel: "x64"
  
  version :latest
  sha256 :no_check

  url "https://api.pulsedownloader.com/api/v1/utils/pulse-client-download/mac-#{arch}"
  name "Pulse Downloader"
  desc "Audio product downloader"
  homepage "https://pulsedownloader.com/"

  depends_on :macos

  # homebrew-cask/pulse also named "Pulse.app", renamed to avoid conflict
  app "Pulse.app", target: "Pulse Downloader.app"

  uninstall quit:   [
              "com.pulsedownloader.client",
              "com.pulsedownloader.client.helper",
            ],
            delete: [
              "~/Library/Caches/com.pulsedownloader.client.ShipIt/",
              "~/Library/Caches/com.pulsedownloader.client/",
              "~/Library/Caches/pulse-updater/",
              "~/Library/HTTPStorages/com.pulsedownloader.client/",
            ]

  zap delete: [
    "~/Library/Application Support/Pulse",
    "~/Library/Logs/Pulse",
    "~/Library/Preferences/com.pulsedownloader.client.plist",
  ]
end
