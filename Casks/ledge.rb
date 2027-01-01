cask "ledge" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/ledge on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.2.0"
  sha256 "d370afd48199f6d2f854347d1461537a8ab733b88abc8865e6bf698b47bdbffb"

  url "https://github.com/gustaferiksson/ledge/releases/download/v#{version}/Ledge-#{version}.zip"
  name "Ledge"
  desc "Temporary shelf for files in the notch and beside the Dock"
  homepage "https://github.com/gustaferiksson/ledge"

  auto_updates true
  depends_on macos: :tahoe

  app "Ledge.app"

  zap trash: "~/Library/Preferences/dev.gustaf.Ledge.plist"
end
