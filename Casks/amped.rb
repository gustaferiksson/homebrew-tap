cask "amped" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/amped on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.4.4"
  sha256 "b90d4d08d816c5f24989b94195e5510e6ed47cd73c23ee3d169d7404d3b6b792"

  url "https://github.com/gustaferiksson/amped/releases/download/v#{version}/Amped-#{version}.zip"
  name "Amped"
  desc "Menu bar app that keeps your Mac awake, even with the lid closed"
  homepage "https://amped.gustaf.dev"

  depends_on macos: :tahoe

  app "Amped.app"
  binary "#{appdir}/Amped.app/Contents/Helpers/amped"

  zap trash: "~/Library/Preferences/dev.gustaf.Amped.plist"
end
