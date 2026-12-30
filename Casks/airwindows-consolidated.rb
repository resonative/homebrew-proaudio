cask "airwindows-consolidated" do
  version "2026-12-23-3117e4a"
  sha256 "3f879f88d050b8fc7dc1353d87932053352253698acc5b3a3a5403be3b9be3e6"

  url "https://github.com/baconpaul/airwin2rack/releases/download/DAWPlugin/airwindows-consolidated-macOS-#{version}.dmg"
  name "Airwindows Consolidated"
  desc "Consolidated airwindows plugin and standalone"
  homepage "https://www.airwindows.com/consolidated/"

  # livecheck do
  #   url "https://github.com/baconpaul/airwin2rack/releases/tag/DAWPlugin"
  #   regex(/airwindows-consolidated-macOS-(\d{4}-\d{2}\d{2}).*?\.dmg/i)
  # end

  auto_updates false
  depends_on :macos

  pkg "airwindows-consolidated-macOS-#{version}.pkg"

  uninstall quit:    "com.airwindows.all-windows",
            pkgutil: [
              "org.surge-synth-team.airwindows-consolidated.app.pkg",
              "org.surge-synth-team.airwindows-consolidated.clap.pkg",
              "org.surge-synth-team.airwindows-consolidated.component.pkg",
              "org.surge-synth-team.airwindows-consolidated.vst3.pkg",
            ]

  zap trash: "~/Library/Application Support/Airwindows Consolidated.settings"
end
