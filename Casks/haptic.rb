cask "haptic" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/haptic on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.1.2"
  sha256 "f6af1c4b131213ed0857b9b33869deae98d3157d42e65e4c21254796d497807b"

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
