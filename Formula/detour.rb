class Detour < Formula
  desc "Run the project's package manager whatever you type"
  homepage "https://github.com/gustaferiksson/detour"
  url "https://github.com/gustaferiksson/detour/archive/refs/tags/v0.0.1.tar.gz"
  sha256 "5120093c173106f5eebf0dd7e41d310f15aa7e9848ba278c8253be853f66f6cc"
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
    assert_match "funcstack", shell_output("#{bin}/detour init zsh")
  end
end
