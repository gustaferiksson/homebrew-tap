cask "fleet" do
  version "0.15.2"
  sha256 "7882d90d62336e9b5c2b047bc41759b1c463dd6d326c525d26cb720f49c427ee"

  url "https://github.com/gustaferiksson/fleet/releases/download/v#{version}/Fleet-#{version}.zip"
  name "Fleet"
  desc "Monitor and control your servers"
  homepage "https://github.com/gustaferiksson/fleet"

  depends_on macos: :tahoe

  app "Fleet.app"

  zap trash: [
    "~/Library/Application Scripts/dev.gustaf.fleet",
    "~/Library/Containers/dev.gustaf.fleet",
  ]
end
