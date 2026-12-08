class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/releases/download/v0.4.0/apple-explorer-0.4.0.tar.gz"
  sha256 "c02b2d637e0ec254be3d5fc617258d97658d77e7630760dee80595756c62cbc0"
  license "MIT"
  head "https://github.com/cwmoriarty/apple-explorer.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.4.0", shell_output("#{bin}/apple-explorer --version")
  end
end
