cask "complete-access-hub" do
  on_arm do
    version "2.31.4"
    sha256 "f786df01bd86a03966055a15545b00c35a0ef124cbbff901959ea6f06ca8c175"

    url "https://cdn1.slatedigital.com/sd-connect-releases/latest/Complete%20Access%20Hub-#{version}-arm64.dmg"
  end
  on_intel do
    version "2.31.4"
    sha256 "5929faed871100c762f4cdaa694363539ef6e8412e2b85629866c5411fcb0888"

    url "https://cdn1.slatedigital.com/sd-connect-releases/latest/Complete%20Access%20Hub-#{version}.dmg"
  end

  name "Complete Access Hub"
  desc "Product manager for Slate Digital, Solid State Logic and Harrion Audio"
  homepage "https://app.completeaccess.audio/shop"

  depends_on :macos

  app "Complete Access Hub.app"

  uninstall launchctl: "com.slatedigital.cah-agent",
            quit: [
              "com.slatedigital.connect",
              "com.slatedigital.connect.helper",
            ],
            delete: [
              "~/Library/LaunchAgents/com.slatedigital.cah-agent",
              "~/Library/Preferences/com.slatedigital.connect.plist"
            ]

end
