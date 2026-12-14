class Legacyfs < Formula
  desc "Read-only archival filesystem library and FUSE driver for 37 formats"
  homepage "https://github.com/cwmoriarty/legacyfs"
  url "https://github.com/cwmoriarty/legacyfs/archive/refs/tags/v0.7.0.tar.gz"
  sha256 "bf25c3e6a171493237b90662fa236a3ae92dd989e75e6a45506232e59f7edd5c"
  license "MIT"
  head "https://github.com/cwmoriarty/legacyfs.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.7.0", shell_output("#{bin}/legacyfs --version")
    assert_match "reiserfs", shell_output("#{bin}/legacyfs formats")
    assert_match "f2fs", shell_output("#{bin}/legacyfs formats")
    assert_match "zfs", shell_output("#{bin}/legacyfs formats")
    assert_match "bcachefs", shell_output("#{bin}/legacyfs formats")
  end
end
