cask "lumiere-finder" do
  version "1.3-b2"
  sha256 "4807005b4176859820c097f46483ede7983c86a6c07b0f1b4dbf498ce2f35601"

  url "https://github.com/dorneradam/lumiere-finder-releases/releases/download/v#{version}/LumiereFinder-#{version}.dmg"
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
