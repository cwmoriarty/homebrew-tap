cask "apple-photos-dedupe" do
  version "1.0.2"
  sha256 "0af5d734d782f576e173fad7b16ee5f36aa7083f5407aace75007913bdf6e375"

  url "https://github.com/cwmoriarty/apple-photos-dedupe/releases/download/v#{version}/apple-photos-dedupe-#{version}.dmg"
  name "apple-photos-dedupe"
  desc "Duplicate photo and video finder for Apple Photos and local folders"
  homepage "https://cwmoriarty.com/apple-photos-dedupe/"

  depends_on macos: :sequoia

  app "apple-photos-dedupe.app"

  zap trash: "~/Library/Containers/com.cwmoriarty.apple-photos-dedupe"
end
