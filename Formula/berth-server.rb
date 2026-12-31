class BerthServer < Formula
  # Installs the same zip as the cask, whose version and sha256 the release workflow bumps.
  # Homebrew keeps a copy of this file in the installed folder, without the cask next to it.
  cask = Pathname(__dir__).parent/"Casks/berth.rb"
  release, checksum = if cask.exist?
    cask.read.scan(/^  (?:version|sha256) "(.+)"$/).flatten
  else
    [Pathname(__dir__).parent.basename, "0" * 64]
  end

  desc "Runs Claude Code sessions on a headless Mac for Berth and Berth Remote"
  homepage "https://github.com/gustaferiksson/berth"
  url "https://github.com/gustaferiksson/berth/releases/download/v#{release}/Berth-#{release}.zip"
  sha256 checksum

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    (libexec/"Berth.app").install "Contents"
    (bin/"berth-server").write <<~SH
      #!/bin/sh
      exec "#{opt_libexec}/Berth.app/Contents/MacOS/Berth" server "$@"
    SH
  end

  service do
    run [opt_bin/"berth-server", "run"]
    keep_alive true
    log_path var/"log/berth-server.log"
    error_log_path var/"log/berth-server.log"
  end

  def caveats
    <<~TEXT
      Start it and show the pairing code with:
        berth-server setup
    TEXT
  end

  test do
    assert_match "berth-server setup", shell_output("#{bin}/berth-server 2>&1", 1)
  end
end
