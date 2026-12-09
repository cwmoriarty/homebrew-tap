class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/archive/refs/tags/v0.4.1.tar.gz"
  sha256 "153b756f85b605289282810745cbf5ddcbe9b5233883c153a52ef0e0e8af6f86"
  license "MIT"
  head "https://github.com/cwmoriarty/apple-explorer.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.4.1", shell_output("#{bin}/apple-explorer --version")
  end
end
