cask "klevgrand-helper" do
  version :latest
  sha256 :no_check

  url "https://klevgrand.com/api/downloads/helper/macOS"
  name "Klevgrand Helper"
  desc "Klevgrand plugins install manager"
  homepage "https://klevgrand.com/helper"

  depends_on :macos

  app "Klevgrand Helper.app"

  uninstall launchctl: "com.Klevgrand.Helper.PrivTool",
            quit:      "com.Klevgrand.Helper",
            delete:    [
              "~/Library/Caches/com.Klevgrand.Helper/",
              "~/Library/HTTPStorages/com.Klevgrand.Helper/",
            ]
end
