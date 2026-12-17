cask "unquarantine" do
  version "1.0.0"
  sha256 "8158dc179ab8a0fdf5b859cff8fd160fa814ce6c07a1bb2b4aca669d68e19b28"

  url "https://github.com/tobemaster56/unquarantine/releases/download/v#{version}/Unquarantine-universal.zip"
  name "Unquarantine"
  desc "Menu bar utility to detect Gatekeeper blocks and unquarantine apps"
  homepage "https://github.com/tobemaster56/unquarantine"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "Unquarantine.app"

  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Unquarantine.app"],
                   sudo: false
  end

  uninstall launchctl: "com.aios.unquarantine",
            quit:      "com.aios.unquarantine"

  zap trash: [
    "~/Library/LaunchAgents/com.aios.unquarantine.plist",
    "~/Library/Logs/Unquarantine.log",
  ]

  caveats <<~EOS
    Unquarantine is ad-hoc signed (no Apple Developer certificate); its own
    quarantine attribute has been cleared automatically during installation.

    On first launch, follow the floating guide window to drag Unquarantine.app
    into:
      System Settings -> Privacy & Security -> App Management
  EOS
end
