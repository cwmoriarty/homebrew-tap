class Legacyfs < Formula
  desc "Read-only archival filesystem library and FUSE driver for 37 formats"
  homepage "https://github.com/cwmoriarty/legacyfs"
  url "https://github.com/cwmoriarty/legacyfs/releases/download/v0.3.0/legacyfs-0.3.0.tar.gz"
  sha256 "e1e26a941b1bb683de5ac12a0fe481ed1688a90b7bdada6479ce1440ee4193c8"
  license "MIT"
  head "https://github.com/cwmoriarty/legacyfs.git", branch: "main"

  def install
    system "make", "WITH_FUSE=auto"
    system "make", "install", "WITH_FUSE=auto", "PREFIX=#{prefix}"
  end

  test do
    assert_match "0.3.0", shell_output("#{bin}/legacyfs --version")
    assert_match "reiserfs", shell_output("#{bin}/legacyfs formats")
  end
end
