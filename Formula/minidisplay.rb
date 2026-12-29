class Minidisplay < Formula
  desc "Virtual display in any resolution for headless Macs"
  homepage "https://github.com/gustaferiksson/minidisplay"
  url "https://github.com/gustaferiksson/minidisplay/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "3ca58529137bac756d08292442ebfc2b9c51c7ecd8ebb9237bcb9a150ff8f750"
  license "MIT"

  depends_on :macos

  def install
    system "/usr/bin/swiftc", "-O", "-import-objc-header", "CGVirtualDisplay.h",
           "minidisplay.swift", "-o", "minidisplay"
    bin.install "minidisplay"
  end

  service do
    run opt_bin/"minidisplay"
    keep_alive true
    log_path var/"log/minidisplay.log"
    error_log_path var/"log/minidisplay.log"
  end

  test do
    assert_match "invalid resolution bogus", shell_output("#{bin}/minidisplay -resolution bogus 2>&1", 1)
  end
end
