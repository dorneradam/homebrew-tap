cask "lumiere-finder-universal" do
  version "1.3-b1"
  sha256 "5f7215af291234edf28f97b4af7e5d4d34d1a9555269ee44a5dc873569b267bc"

  url "https://github.com/dorneradam/lumiere-finder-releases/releases/download/v#{version}/LumiereFinder-#{version}-universal.dmg",
      verified: "github.com/dorneradam/lumiere-finder-releases/"
  name "Lumiere Finder"
  desc "Dual-panel file manager (universal build for Intel and Apple silicon)"
  homepage "https://lumierefinder.app/"

  livecheck do
    url "https://lumierefinder.app/get/update.json"
    strategy :json do |json|
      "#{json["version"]}-b#{json["buildNumber"]}"
    end
  end

  auto_updates true
  conflicts_with cask: "lumiere-finder"
  depends_on macos: :ventura

  app "Lumiere Finder.app"

  zap trash: [
    "~/Library/Application Support/LumiereFinder",
    "~/Library/Caches/ch.grandjour.lumierefinder",
    "~/Library/HTTPStorages/ch.grandjour.lumierefinder",
    "~/Library/Preferences/ch.grandjour.lumierefinder.plist",
    "~/Library/Saved Application State/ch.grandjour.lumierefinder.savedState",
  ]
end
