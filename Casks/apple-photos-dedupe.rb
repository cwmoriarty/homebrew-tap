cask "apple-photos-dedupe" do
  version "1.0.4"
  sha256 "492162bc420f098d5a345438b3a9d552ec795fd74895cc815982c11083b25ac1"

  url "https://github.com/cwmoriarty/apple-photos-dedupe/releases/download/v#{version}/apple-photos-dedupe-#{version}.dmg"
  name "apple-photos-dedupe"
  desc "Duplicate photo and video finder for Apple Photos and local folders"
  homepage "https://cwmoriarty.com/apple-photos-dedupe/"

  depends_on macos: :sequoia

  app "apple-photos-dedupe.app"

  zap trash: "~/Library/Containers/com.cwmoriarty.apple-photos-dedupe"
end
