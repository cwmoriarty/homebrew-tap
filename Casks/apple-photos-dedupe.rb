cask "apple-photos-dedupe" do
  version "1.1.0"
  sha256 "069f01724e88fb4b76f7f7f9a284f2ab0cfebaeed4be3caf485e92b67ce704e5"

  url "https://github.com/cwmoriarty/apple-photos-dedupe/releases/download/v#{version}/apple-photos-dedupe-#{version}.dmg"
  name "apple-photos-dedupe"
  desc "Duplicate photo and video finder for Apple Photos and local folders"
  homepage "https://cwmoriarty.com/apple-photos-dedupe/"

  depends_on macos: :sequoia

  app "apple-photos-dedupe.app"

  zap trash: "~/Library/Containers/com.cwmoriarty.apple-photos-dedupe"
end
