cask "tailcontrol" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/tailcontrol on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.1.0"
  sha256 "5360e26db7abbe397cdebbf6d9731672eb10ba4d514f5b0d1414bb9361d8d553"

  url "https://github.com/gustaferiksson/tailcontrol/releases/download/v#{version}/Tailcontrol-#{version}.zip"
  name "Tailcontrol"
  desc "Control Center toggle for Tailscale"
  homepage "https://github.com/gustaferiksson/tailcontrol"

  auto_updates true
  depends_on macos: :tahoe

  app "Tailcontrol.app"

  uninstall quit: "dev.gustaf.Tailcontrol"

  zap trash: [
    "~/Library/Containers/dev.gustaf.Tailcontrol.TailcontrolControl",
    "~/Library/Group Containers/82K3YC8HVF.dev.gustaf.Tailcontrol",
    "~/Library/Preferences/dev.gustaf.Tailcontrol.plist",
  ]
end
