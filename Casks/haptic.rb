cask "haptic" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/haptic on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.0.0"
  sha256 "0000000000000000000000000000000000000000000000000000000000000000"

  url "https://github.com/gustaferiksson/haptic/releases/download/v#{version}/Haptic-#{version}.zip"
  name "Haptic"
  desc "Menu bar app and CLI that play haptics on MX Master 4 and the trackpad"
  homepage "https://haptic.gustaf.dev"

  auto_updates true
  depends_on macos: :tahoe

  app "Haptic.app"
  binary "#{appdir}/Haptic.app/Contents/Helpers/haptic"

  uninstall launchctl: "dev.gustaf.Haptic.agent",
            quit:      "dev.gustaf.Haptic",
            delete:    "~/Library/Application Support/Logi/LogiPluginService/Plugins/HapticBridge.link"

  zap trash: [
    "~/Library/Application Support/Haptic",
    "~/Library/Preferences/dev.gustaf.Haptic.plist",
  ]
end
