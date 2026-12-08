cask "montserrat" do
  version "1.6.0"
  sha256 "f7f7e9e6a969f956593dddb5afca5a0dfcba740980ec55bf757a7b6ee5fd8726"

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
