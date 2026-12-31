cask "amped" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/amped on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.4.3"
  sha256 "3a82fbb52504eaa7af459ffdfc16534b562a1bdfc0fea1fbda85eb5e0b634532"

  url "https://github.com/gustaferiksson/amped/releases/download/v#{version}/Amped-#{version}.zip"
  name "Amped"
  desc "Menu bar app that keeps your Mac awake, even with the lid closed"
  homepage "https://amped.gustaf.dev"

  depends_on macos: :tahoe

  app "Amped.app"
  binary "#{appdir}/Amped.app/Contents/Helpers/amped"

  zap trash: "~/Library/Preferences/dev.gustaf.Amped.plist"
end
