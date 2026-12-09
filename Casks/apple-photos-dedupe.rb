cask "apple-photos-dedupe" do
  version "1.0.3"
  sha256 "5bf1191835828c5bd2b270fb17f9bfad48c1740d9398747962099a519a67bb29"

  url "https://github.com/cwmoriarty/apple-photos-dedupe/releases/download/v#{version}/apple-photos-dedupe-#{version}.dmg"
  name "apple-photos-dedupe"
  desc "Duplicate photo and video finder for Apple Photos and local folders"
  homepage "https://cwmoriarty.com/apple-photos-dedupe/"

  depends_on macos: :sequoia

  app "apple-photos-dedupe.app"

  zap trash: "~/Library/Containers/com.cwmoriarty.apple-photos-dedupe"
end
