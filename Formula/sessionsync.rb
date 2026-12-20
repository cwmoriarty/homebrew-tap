class Sessionsync < Formula
  desc "Local browser session and tab recovery CLI, Native Messaging host, and extension"
  homepage "https://sessionsync.app"
  url "https://github.com/cwmoriarty/sessionsync/archive/refs/tags/v0.3.1.tar.gz"
  sha256 "749912ad26261280dc3d950ddc0570dda23ded6271e66de6d8d78ed5d4352909"
  license "MIT"
  head "https://github.com/cwmoriarty/sessionsync.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "package.json", "bin", "extension", "native-host"

    (bin/"sessionsync").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/bin/sessionsync.js" "$@"
    EOS

    (bin/"sessionsync-host").write <<~EOS
      #!/bin/bash
      exec "#{Formula["node"].opt_bin}/node" "#{libexec}/native-host/host.js" "$@"
    EOS
  end

  def caveats
    <<~EOS
      To load the browser extension unpacked:
        open "$(sessionsync extension-path)"

      Then register the local profile scanner with your extension ID from chrome://extensions:
        sessionsync install-host --chrome-id <extension-id>
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sessionsync --version")
    assert_predicate Pathname.new(shell_output("#{bin}/sessionsync extension-path").strip)/"manifest.json", :exist?
  end
end
