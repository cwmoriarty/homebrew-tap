cask "montserrat" do
  version "1.7.0"
  sha256 "f12f5c02179139b1f35ba8a6eb103c6c754e4300fe9f3fb60fada44de0433da2"

  url "https://github.com/cwmoriarty/montserrat/releases/download/v#{version}/Montserrat-#{version}.dmg"
  name "Montserrat"
  desc "Mount, read, write, check, and format Linux, NTFS, and archival drives"
  homepage "https://monsterrat.app/"

  depends_on macos: :ventura

  app "Montserrat.app"
  binary "#{appdir}/Montserrat.app/Contents/Resources/bin/montserrat"

  zap trash: "~/Library/Preferences/com.cwmoriarty.montserrat.app.plist"
end
