class Sessionsync < Formula
  desc "Local browser session and tab recovery CLI, Native Messaging host, and extension"
  homepage "https://sessionsync.app"
  url "https://github.com/cwmoriarty/sessionsync/archive/refs/tags/v0.3.3.tar.gz"
  sha256 "ea1cf8dca96111fdd515ed5e8e671d3cc0108a327d6519ea6ef19f518852f34d"
  license "MIT"
  head "https://github.com/cwmoriarty/sessionsync.git", branch: "main"

  depends_on "node"

  def install
    libexec.install "package.json", "bin", "extension", "native-host"

    (bin/"sessionsync").write <<~EOS
      #!/bin/bash
      export SESSIONSYNC_ROOT="#{opt_libexec}"
      export SESSIONSYNC_NODE="#{formula_opt_bin("node")}/node"
      exec "#{formula_opt_bin("node")}/node" "#{opt_libexec}/bin/sessionsync.js" "$@"
    EOS

    (bin/"sessionsync-host").write <<~EOS
      #!/bin/bash
      export SESSIONSYNC_ROOT="#{opt_libexec}"
      export SESSIONSYNC_NODE="#{formula_opt_bin("node")}/node"
      exec "#{formula_opt_bin("node")}/node" "#{opt_libexec}/native-host/host.js" "$@"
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
    assert_match version.to_s, shell_output("#{bin}/sessionsync-host --version")
    assert_path_exists Pathname.new(shell_output("#{bin}/sessionsync extension-path").strip)/"manifest.json"
  end
end
