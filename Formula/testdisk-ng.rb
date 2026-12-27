class TestdiskNg < Formula
  desc "Partition recovery, filesystem browsing, and file carving tool"
  homepage "https://cwmoriarty.github.io/TestDisk-NG/"
  url "https://github.com/cwmoriarty/TestDisk-NG/archive/refs/tags/v7.11.1-ng.tar.gz"
  sha256 "b83cf4db16975a0fe23732c76e984f61fe4463ffe61d19b589b124b7016a6eb0"
  license "GPL-2.0-or-later"
  head "https://github.com/cwmoriarty/TestDisk-NG.git", branch: "main"

  conflicts_with "testdisk", because: "both install fidentify and overlapping man pages"

  depends_on "autoconf" => :build
  depends_on "automake" => :build
  depends_on "pkgconf" => :build

  uses_from_macos "ncurses"
  uses_from_macos "zlib"

  on_linux do
    depends_on "e2fsprogs"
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
