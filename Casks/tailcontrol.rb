cask "tailcontrol" do
  # version + sha256 are bumped automatically by the release workflow in
  # github.com/gustaferiksson/tailcontrol on each tagged release. The placeholders
  # below are replaced on the first `git tag v… && git push`.
  version "0.1.1"
  sha256 "33d09d0cfac2846abd8af128a3d5d56dd3fbe166b06f1b886fc33e1eb49e13f5"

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
