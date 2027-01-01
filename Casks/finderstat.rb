cask "finderstat" do
  version "4.0.0"
  sha256 "dc653c72afe5fbab180839f824ed4723e6c72d590d2705fa02e1d835a722ad0a"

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
