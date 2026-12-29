cask "fleet" do
  version "0.8.0"
  sha256 "dd06dd9fc7f06b623fc6699969b11a3ae77dbe14c278633a5914f69f5b767057"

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
