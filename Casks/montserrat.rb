cask "montserrat" do
  version "1.6.1"
  sha256 "35e9b0a797f6c23b0016e135dad4943d6d55df54ea9aca8b539beac4f41bf577"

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
