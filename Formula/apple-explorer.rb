class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/releases/download/v0.2.0/apple-explorer-0.2.0.tar.gz"
  sha256 "7e6694434d0a262173323c02f66d4f8d4acb1ac3bd90610afae0322d1e1ffbe6"
  license "MIT"
  head "https://github.com/cwmoriarty/apple-explorer.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.2.0", shell_output("#{bin}/apple-explorer --version")
  end
end
