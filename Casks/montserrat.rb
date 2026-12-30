cask "montserrat" do
  version "2.1.0"
  sha256 "9d4710c057c6bf3ff513f408e741e32d1d4233a730ee8c9f8b655ecfe7e0faba"

  url "https://github.com/cwmoriarty/montserrat/releases/download/v#{version}/Montserrat-#{version}.dmg"
  name "Montserrat"
  desc "Mount, read, write, check, and format Linux, NTFS, and archival drives"
  homepage "https://monsterrat.app/"

  depends_on macos: :ventura

  app "Montserrat.app"
  binary "#{appdir}/Montserrat.app/Contents/Resources/bin/montserrat"

  zap trash: "~/Library/Preferences/com.cwmoriarty.montserrat.app.plist"
end
