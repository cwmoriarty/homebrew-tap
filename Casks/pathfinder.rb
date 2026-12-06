cask "pathfinder" do
  version "1.0.0"
  sha256 "d6cde3a90c7f951043334a74a957165a4688175d209758b4e9921242d6f80e70"

  url "https://github.com/cwmoriarty/PathFinder/releases/download/v#{version}/PathFinder-#{version}.zip"
  name "PathFinder"
  desc "Finder Quick Action to copy POSIX paths"
  homepage "https://github.com/cwmoriarty/PathFinder"

  service "Copy POSIX Path.workflow"

  postflight do
    service_key = "com.apple.services.copy-posix-path - Copy POSIX Path - runWorkflowAsService"
    plist_xml = "<dict><key>presentation_modes</key><dict><key>ContextMenu</key><true/><key>FinderPreview</key><true/><key>ServicesMenu</key><true/><key>TouchBar</key><false/></dict></dict>"

    system_command "/usr/bin/defaults",
                   args: ["write", "pbs", "NSServicesStatus", "-dict-add", service_key, plist_xml]
    system_command "/System/Library/CoreServices/pbs", args: ["-flush"]
    system_command "/System/Library/CoreServices/pbs", args: ["-update"]
    system_command "/usr/bin/killall", args: ["Finder"], must_succeed: false
  end

  uninstall_postflight do
    service_key = "com.apple.services.copy-posix-path - Copy POSIX Path - runWorkflowAsService"
    plist_xml = "<dict><key>presentation_modes</key><dict><key>ContextMenu</key><false/><key>FinderPreview</key><false/><key>ServicesMenu</key><false/><key>TouchBar</key><false/></dict></dict>"

    system_command "/usr/bin/defaults",
                   args: ["write", "pbs", "NSServicesStatus", "-dict-add", service_key, plist_xml],
                   must_succeed: false
    system_command "/System/Library/CoreServices/pbs", args: ["-flush"], must_succeed: false
    system_command "/System/Library/CoreServices/pbs", args: ["-update"], must_succeed: false
    system_command "/usr/bin/killall", args: ["Finder"], must_succeed: false
  end

  caveats <<~EOS
    Right-click any file or folder in Finder → Quick Actions → Copy POSIX Path.
    If not visible immediately, open Quick Actions → Customize... and ensure Copy POSIX Path is checked.
  EOS
end
