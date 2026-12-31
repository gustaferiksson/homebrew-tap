cask "fleet" do
  version "0.9.2"
  sha256 "63449899d1c62acb7f910caef0ce0e97469ef8d5c892d8408e1a269f59f1448a"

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
