cask "lumiere-finder" do
  version "1.3-b1"
  sha256 "bbdf60fbd7506a8857dd5ea92b33dba6790f36f775a561f529592c9eed2720f3"

  url "https://github.com/dorneradam/lumiere-finder-releases/releases/download/v#{version}/LumiereFinder-#{version}.dmg",
      verified: "github.com/dorneradam/lumiere-finder-releases/"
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
