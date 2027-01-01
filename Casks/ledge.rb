cask "ledge" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/ledge on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.1.0"
  sha256 "692422ce5d7932b2f8beec191e236150e92cfee71d332d5b400b73e5f727eb64"

  url "https://github.com/gustaferiksson/ledge/releases/download/v#{version}/Ledge-#{version}.zip"
  name "Ledge"
  desc "Temporary shelf for files in the notch and beside the Dock"
  homepage "https://github.com/gustaferiksson/ledge"

  auto_updates true
  depends_on macos: :tahoe

  app "Ledge.app"

  zap trash: "~/Library/Preferences/dev.gustaf.Ledge.plist"
end
