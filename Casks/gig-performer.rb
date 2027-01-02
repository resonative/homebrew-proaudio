cask "gig-performer" do
  version "5.4.2"
  sha256 "1bb1ffc3d7d6f48c008558b0ebb3a35f66def3a318fe61052b49bf9fc07fe29e"

  url "https://files.gigperformer.com/GP5Pro/GigPerformer5-Universal-#{version}.dmg"
  name "Gig Performer"
  desc "Live Performance Audio Plugin Host"
  homepage "https://gigperformer.com/"

  livecheck do
    url "https://gigperformer.com/download-requested"
    regex(/Current version:\s+(\d+(?:\.\d+)+)/i)
  end

  auto_updates true
  depends_on :macos

  pkg "GigPerformer5 #{version}.pkg",
      choices: [
        {
          "choiceIdentifier" => "installer_choice_2", # LostIn70s
          "choiceAttribute"  => "selected",
          "attributeSetting" => 0,
        },
        {
          "choiceIdentifier" => "installer_choice_4", # SynthMasterPlayerContentGP
          "choiceAttribute"  => "selected",
          "attributeSetting" => 0,
        },
        {
          "choiceIdentifier" => "installer_choice_5", # SynthMasterPlayerVST3
          "choiceAttribute"  => "selected",
          "attributeSetting" => 0,
        },
        {
          "choiceIdentifier" => "installer_choice_6", # THUGigPerformer
          "choiceAttribute"  => "selected",
          "attributeSetting" => 0,
        },
      ]

  uninstall quit:    "com.deskew.gigperformer5",
            pkgutil: [
              "com.deskew.GPRelayer",
              "com.deskew.pkg.GP5",
            ]

  zap trash: [
    "~/Library/Application Support/GigPerformer",
    "~/Library/Caches/com.deskew.gigperformer5",
    "~/Library/Caches/GigPerformer5",
    "~/Library/com.deskew.gigperformer5mac",
    "~/Library/HTTPStorages/com.deskew.gigperformer5",
    "~/Library/Preferences/com.deskew.gigperformer5.plist",
  ]

  caveats "This formula does not install extra contents for Gig Performer."
end
