class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/archive/refs/tags/v0.4.3.tar.gz"
  sha256 "89e595fac439204e485c592efb914607a40bb06330953e6f84dfd6c6dc1476b0"
  license "MIT"
  head "https://github.com/cwmoriarty/apple-explorer.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.4.3", shell_output("#{bin}/apple-explorer --version")
  end
end
