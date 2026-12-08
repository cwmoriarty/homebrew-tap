cask "photos-dedupe" do
  version "1.0.1"
  sha256 "0ed1cf397e0f467f63c247b18790b92549319e7a95d0ee9c0aa7dc0369cf86f2"

  url "https://github.com/cwmoriarty/apple-photos-dedupe/releases/download/v#{version}/PhotosDedupe-#{version}.dmg",
      verified: "github.com/cwmoriarty/apple-photos-dedupe/"
  name "PhotosDedupe"
  desc "Duplicate photo and video finder for Apple Photos and local folders"
  homepage "https://cwmoriarty.com/apple-photos-dedupe/"

  depends_on macos: :sequoia

  app "PhotosDedupe.app"

  zap trash: "~/Library/Containers/com.cwmoriarty.apple-photos-dedupe"
end
