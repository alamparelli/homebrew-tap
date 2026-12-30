cask "alfos" do
  version "0.5.0"
  sha256 "34187083d2bcfd20bd0fb3bfe8ddb8473cf79d4d019867ed144e1ea537e43e18"

  url "https://github.com/alamparelli/alfos/releases/download/v#{version}/Alfos-#{version}.dmg"
  name "Alfos"
  desc "Scheduled AI agent jobs on your apps, with approval for irreversible actions"
  homepage "https://alfos.ai/"

  livecheck do
    url "https://github.com/alamparelli/alfos/releases/latest/download/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on macos: :sonoma

  app "Alfos.app"
  binary "#{appdir}/Alfos.app/Contents/Helpers/alfos"

  zap trash: [
    "~/alfos",
    "~/Library/Caches/be.obsidian-it.alf",
    "~/Library/Group Containers/group.be.obsidian-it.alf",
    "~/Library/HTTPStorages/be.obsidian-it.alf",
    "~/Library/LaunchAgents/be.obsidian-it.alf.looper.*",
    "~/Library/Preferences/be.obsidian-it.alf.plist",
  ]
end
