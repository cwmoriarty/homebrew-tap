cask "apple-photos-dedupe" do
  version "1.0.5"
  sha256 "0e3f66955a875b73fec365c89d334a94c398a1834e6e9ea90181af6ffd6e3d95"

  url "https://github.com/cwmoriarty/apple-photos-dedupe/releases/download/v#{version}/apple-photos-dedupe-#{version}.dmg"
  name "apple-photos-dedupe"
  desc "Duplicate photo and video finder for Apple Photos and local folders"
  homepage "https://cwmoriarty.com/apple-photos-dedupe/"

  depends_on macos: :sequoia

  app "apple-photos-dedupe.app"

  zap trash: "~/Library/Containers/com.cwmoriarty.apple-photos-dedupe"
end
