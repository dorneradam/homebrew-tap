cask "lumiere-finder-universal" do
  version "1.2-b4"
  sha256 "09a313f340b722ce0baff9be094292c5d9a283a23f9ca11ff72820ca0f060f47"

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
