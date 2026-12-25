cask "montserrat" do
  version "1.7.1"
  sha256 "14ee65b8e1f321da39eec0de4ba3baa295b696fbe612763f6379104729319184"

  url "https://github.com/cwmoriarty/montserrat/releases/download/v#{version}/Montserrat-#{version}.dmg"
  name "Montserrat"
  desc "Mount, read, write, check, and format Linux, NTFS, and archival drives"
  homepage "https://monsterrat.app/"

  depends_on macos: :ventura

  app "Montserrat.app"
  binary "#{appdir}/Montserrat.app/Contents/Resources/bin/montserrat"

  zap trash: "~/Library/Preferences/com.cwmoriarty.montserrat.app.plist"
end
