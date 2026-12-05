cask "alfos" do
  version "0.4.0"
  sha256 "583e821fb5df217fbaf6bd7aed15daabb1fc5a017c8482602eec0b3f95040d85"

  url "https://github.com/alamparelli/alfos/releases/download/v#{version}/Alfos-#{version}.dmg"
  name "Alfos"
  desc "Scheduled AI agent jobs on Mac apps, with approval for irreversible actions"
  homepage "https://alfos.ai/"

  livecheck do
    url "https://github.com/alamparelli/alfos/releases/latest/download/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: ">= :sonoma"

  app "Alfos.app"
  binary "#{appdir}/Alfos.app/Contents/Helpers/alfos"

  uninstall script: {
    executable: "#{appdir}/Alfos.app/Contents/Helpers/alfos",
    args:       ["uninstall", "--yes"],
  }

  zap trash: [
    "~/alfos",
    "~/Library/Caches/be.obsidian-it.alf",
    "~/Library/Group Containers/group.be.obsidian-it.alf",
    "~/Library/HTTPStorages/be.obsidian-it.alf",
    "~/Library/LaunchAgents/be.obsidian-it.alf.looper.*",
    "~/Library/Preferences/be.obsidian-it.alf.plist",
  ]
end
