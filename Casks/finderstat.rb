cask "finderstat" do
  version "4.0.0"
  sha256 "900bb432adc2c517158a581f8e72230f57d9873dfc026aa4ef8da9bc63d25e95"

  url "https://github.com/cwmoriarty/finderstat/releases/download/v#{version}/FinderStat-#{version}-arm64.dmg",
      verified: "github.com/cwmoriarty/finderstat/"
  name "FinderStat"
  desc "Storage visualizer and duplicate finder for macOS"
  homepage "https://dirstat.app"

  depends_on macos: ">= :ventura"
  depends_on arch: :arm64

  app "FinderStat.app"
  binary "#{appdir}/FinderStat.app/Contents/MacOS/finderstat"

  zap trash: [
    "~/Library/Application Support/FinderStat",
  ]
end
