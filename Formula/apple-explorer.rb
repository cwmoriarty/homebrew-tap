class AppleExplorer < Formula
  desc "Portable HFS, HFS+, APFS, FileVault 2, sparsebundle, and Time Machine reader"
  homepage "https://github.com/cwmoriarty/apple-explorer"
  url "https://github.com/cwmoriarty/apple-explorer/releases/download/v0.3.0/apple-explorer-0.3.0.tar.gz"
  sha256 "438afd00b4a2ec9b0d0a662b606bc7f1899216ab1aae5241a4815f662a3c9f66"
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
