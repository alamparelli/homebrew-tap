cask "alfos" do
  version "0.4.1"
  sha256 "3f3f59d2324e740eb0763828157e89ad09f43e4f1fc93e6eebc09e8fb8468558"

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
