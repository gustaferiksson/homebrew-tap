cask "fleet" do
  version "0.15.3"
  sha256 "22758e3f84b94db1847c4239b9591c980604d12b239c8520ff8c3fbb8fc0f99f"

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
