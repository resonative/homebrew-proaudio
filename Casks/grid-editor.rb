cask "grid-editor" do
  arch arm: "arm64", intel: "x64"

  version "1.8.1"
  sha256 arm:   "da39aacd9c7fe2fd88f3a391b647833222c3b63d4da151af3214fec8132cc161",
         intel: "2bde6ce32c430b25c7b6c096672fd179a3aa6aa547672ba2911cdc6b765e5fe1"

  url "https://github.com/intechstudio/grid-editor/releases/download/v#{version}/grid-editor-macos-#{version}-#{arch}.dmg"
  name "Grid Editor"
  desc "Editor and manager for Intech modular midi controller"
  homepage "https://github.com/intechstudio/grid-editor"

  livecheck do
    url "https://github.com/intechstudio/grid-editor/"
    strategy :github_latest
  end

  app "Grid Editor.app"

  uninstall quit:   [
              "intechstudio.grid-editor.app",
              "intechstudio.grid-editor.app.helper",
            ],
            delete: "~/Library/Preferences/intechstudio.grid-editor.app.plist"

  zap delete: "~/Library/Application Support/Grid Editor/"
end
