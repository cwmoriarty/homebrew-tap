class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/archive/refs/tags/v0.4.4.tar.gz"
  sha256 "391d2a29727421d5b0a077a08b5a3178e6951bc4df6e0f48d42cd4a3410b6295"
  license "MIT"
  head "https://github.com/cwmoriarty/apple-explorer.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.4.4", shell_output("#{bin}/apple-explorer --version")
  end
end
