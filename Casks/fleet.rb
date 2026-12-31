cask "fleet" do
  version "0.12.0"
  sha256 "312d5c606833276c1c909a6809fb268a70cbb999dc7cecdd29d53b6ddc4d39d4"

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
