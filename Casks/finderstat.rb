cask "finderstat" do
  version "4.0.0"
  sha256 "5c2490f7eab3d81327190358f1452ba8273a023813f5b3f832f91d1caacd00e2"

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
