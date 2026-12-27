class TestdiskNg < Formula
  desc "Partition recovery, filesystem browsing, and file carving tool"
  homepage "https://cwmoriarty.github.io/TestDisk-NG/"
  url "https://github.com/cwmoriarty/TestDisk-NG/archive/refs/tags/v7.11.0-ng.tar.gz"
  sha256 "7d9653d81fbf35a9cc636fed84a734e80a2077862124127f2e8c3e637e3a0f80"
  license "GPL-2.0-or-later"
  head "https://github.com/cwmoriarty/TestDisk-NG.git", branch: "main"

  conflicts_with "testdisk", because: "both install fidentify and overlapping man pages"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "pkgconf" => :build

  uses_from_macos "ncurses"
  uses_from_macos "zlib"

  on_linux do
    depends_on "util-linux"
  end

  def install
    system "./autogen.sh"
    system "./configure", *std_configure_args,
                          "--disable-silent-rules",
                          "--disable-qt",
                          "--without-ewf",
                          "--without-ntfs3g"
    system "make", "install"
  end

  test do
    assert_match "TestDisk-NG", shell_output("#{bin}/testdisk-ng --version")
    assert_match "PhotoRec-NG", shell_output("#{bin}/photorec-ng --version")
    assert_match "fidentify", shell_output("#{bin}/fidentify --version")
    assert_match '"command": "doctor"', shell_output("#{bin}/testdisk-ng --doctor --json")
  end
end
