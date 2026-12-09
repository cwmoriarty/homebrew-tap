class Legacyfs < Formula
  desc "Read-only archival filesystem library and FUSE driver for 37 formats"
  homepage "https://github.com/cwmoriarty/legacyfs"
  url "https://github.com/cwmoriarty/legacyfs/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "a70bb4880ebd800f9775b8553f8d464af6d7c405d17a5bff9fffcbca15c959d9"
  license "MIT"
  head "https://github.com/cwmoriarty/legacyfs.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.6.1", shell_output("#{bin}/legacyfs --version")
    assert_match "reiserfs", shell_output("#{bin}/legacyfs formats")
    assert_match "f2fs", shell_output("#{bin}/legacyfs formats")
    assert_match "zfs", shell_output("#{bin}/legacyfs formats")
    assert_match "bcachefs", shell_output("#{bin}/legacyfs formats")
  end
end
