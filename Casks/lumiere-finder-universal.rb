cask "lumiere-finder-universal" do
  version "1.3-b1"
  sha256 "11b81de3938adde08b710e244320c6d7716e954580a8bad8a3a555a69c754eb9"

  url "https://lumierefinder.app/get/LumiereFinder-#{version}-universal.zip"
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
