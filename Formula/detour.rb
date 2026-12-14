class Detour < Formula
  desc "Run the project's package manager whatever you type"
  homepage "https://github.com/gustaferiksson/detour"
  url "https://github.com/gustaferiksson/detour/archive/refs/tags/v0.0.3.tar.gz"
  sha256 "98bdd68e54e493cc9008608f5c68660e95ad38c7840c39d6cd16185e75275d5c"
  license "MIT"

  def install
    bin.install "bin/detour"
  end

  def caveats
    <<~EOS
      Add to ~/.zshrc, after any lazy nvm setup:
        eval "$(detour init zsh)"
    EOS
  end

  test do
    assert_match "function npm", shell_output("#{bin}/detour init zsh")
  end
end
