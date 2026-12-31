cask "amped" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/amped on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.4.5"
  sha256 "b530a3e57f1c749ea3dc4e95fd34402b738783233dd54d46c15f4e16e68db986"

  url "https://github.com/gustaferiksson/amped/releases/download/v#{version}/Amped-#{version}.zip"
  name "Amped"
  desc "Menu bar app that keeps your Mac awake, even with the lid closed"
  homepage "https://amped.gustaf.dev"

  depends_on macos: :tahoe

  app "Amped.app"
  binary "#{appdir}/Amped.app/Contents/Helpers/amped"

  zap trash: "~/Library/Preferences/dev.gustaf.Amped.plist"
end
