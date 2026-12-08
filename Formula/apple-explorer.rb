class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/releases/download/v0.3.1/apple-explorer-0.3.1.tar.gz"
  sha256 "7a40abf9c2d021c3fb7e40e674f7b25f628dcde99029379914687890a096f614"
  license "MIT"
  head "https://github.com/cwmoriarty/apple-explorer.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.3.1", shell_output("#{bin}/apple-explorer --version")
  end
end
