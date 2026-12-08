cask "montserrat" do
  version "1.5.0"
  sha256 "56d6aff092da6fc9bdbf329f246270100334d18938b88cb4a3caa341a3201ae7"

  url "https://github.com/cwmoriarty/montserrat/releases/download/v#{version}/Montserrat-#{version}.dmg",
      verified: "github.com/cwmoriarty/montserrat/"
  name "Montserrat"
  desc "Mount, read, write, check, and format Linux, NTFS, and archival drives"
  homepage "https://monsterrat.app/"

  depends_on macos: :ventura

  app "Montserrat.app"
  binary "#{appdir}/Montserrat.app/Contents/Resources/bin/montserrat"

  zap trash: "~/Library/Preferences/com.cwmoriarty.montserrat.app.plist"
end
