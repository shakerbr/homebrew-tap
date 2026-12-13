cask "carrot-notes" do
  version "0.4.0"
  sha256 "e39c6d989c4e44d75b7735638acb24ac0289f77762ce9d7d7f579d705a269953"

  url "https://github.com/shakerbr/carrot-notes/releases/download/v#{version}/carrotnotes_#{version}_universal.dmg",
      verified: "github.com/shakerbr/carrot-notes/"
  name "Carrot Notes"
  desc "Local-first floating desktop sticky notes with Markdown and optional sync"
  homepage "https://carrot-notes.spidrahub.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  app "carrotnotes.app"

  zap trash: [
    "~/Library/Application Support/com.shakerbr.carrotnotes",
    "~/Library/Caches/com.shakerbr.carrotnotes",
    "~/Library/Preferences/com.shakerbr.carrotnotes.plist",
    "~/Library/Saved Application State/com.shakerbr.carrotnotes.savedState",
    "~/Library/WebKit/com.shakerbr.carrotnotes",
  ]
end
