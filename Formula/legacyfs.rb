class Legacyfs < Formula
  desc "Read-only archival filesystem library and FUSE driver for 37 formats"
  homepage "https://github.com/cwmoriarty/legacyfs"
  url "https://github.com/cwmoriarty/legacyfs/releases/download/v0.6.0/legacyfs-0.6.0.tar.gz"
  sha256 "7b406ee3ef9a5299f4d1a2f05abfe76b251fd80a5c301d959ace84a769564466"
  license "MIT"
  head "https://github.com/cwmoriarty/legacyfs.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.6.0", shell_output("#{bin}/legacyfs --version")
    assert_match "reiserfs", shell_output("#{bin}/legacyfs formats")
    assert_match "f2fs", shell_output("#{bin}/legacyfs formats")
    assert_match "zfs", shell_output("#{bin}/legacyfs formats")
    assert_match "bcachefs", shell_output("#{bin}/legacyfs formats")
  end
end
