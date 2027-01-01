cask "ledge" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/ledge on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.4.0"
  sha256 "b9b4ca3926ec5a1bbeccc577b92e8bfe49128646a7fecc3f2bb864907f87de2d"

  url "https://github.com/gustaferiksson/ledge/releases/download/v#{version}/Ledge-#{version}.zip"
  name "Ledge"
  desc "Temporary shelf for files in the notch and beside the Dock"
  homepage "https://github.com/gustaferiksson/ledge"

  auto_updates true
  depends_on macos: :tahoe

  app "Ledge.app"

  zap trash: "~/Library/Preferences/dev.gustaf.Ledge.plist"
end
