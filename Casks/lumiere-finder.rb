cask "lumiere-finder" do
  version "1.2-b4"
  sha256 "0518431c46fab04e9155b5f28cd3c9217de2aa4e9ce46abf3d68b2368b90b794"

  url "https://lumierefinder.app/get/LumiereFinder-#{version}.zip"
  name "Lumiere Finder"
  desc "Dual-panel file manager (Apple silicon build)"
  homepage "https://lumierefinder.app/"

  livecheck do
    url "https://lumierefinder.app/get/update.json"
    strategy :json do |json|
      "#{json["version"]}-b#{json["buildNumber"]}"
    end
  end

  auto_updates true
  conflicts_with cask: "lumiere-finder-universal"
  depends_on arch: :arm64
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
