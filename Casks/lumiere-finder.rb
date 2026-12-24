cask "lumiere-finder" do
  version "1.3-b1"
  sha256 "cdd6169f9b8950eee37cff4e58984848fee245607b0dcdce43fcf6f6e8c6c019"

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
