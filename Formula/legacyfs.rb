class Legacyfs < Formula
  desc "Read-only archival filesystem library and FUSE driver for 37 formats"
  homepage "https://github.com/cwmoriarty/legacyfs"
  url "https://github.com/cwmoriarty/legacyfs/releases/download/v0.5.1/legacyfs-0.5.1.tar.gz"
  sha256 "2a872bdc9b080b9cb7d6542d4dd4635d3445e7235a4f85567723966b8d198eed"
  license "MIT"
  head "https://github.com/cwmoriarty/legacyfs.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.5.1", shell_output("#{bin}/legacyfs --version")
    assert_match "reiserfs", shell_output("#{bin}/legacyfs formats")
    assert_match "f2fs", shell_output("#{bin}/legacyfs formats")
    assert_match "zfs", shell_output("#{bin}/legacyfs formats")
    assert_match "bcachefs", shell_output("#{bin}/legacyfs formats")
  end
end
