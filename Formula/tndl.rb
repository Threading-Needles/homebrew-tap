class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.138"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.138/tndl-0.1.138-aarch64-apple-darwin.tar.gz"
      sha256 "da77bb9c0cd6098f3b9b8175325fe0595e3477d9b581cd7d7524598b3ed5bf67"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.138/tndl-0.1.138-x86_64-apple-darwin.tar.gz"
      sha256 "910492738b5ae43d15be4379277aacd94f08470d4059b31bc8dd50b0412cbfb4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.138/tndl-0.1.138-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfdc9c58e8acd19ae1a26a4537a3c149baf8fa531ff83ace362cb2a6d280894e"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.138/tndl-0.1.138-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "750c16f2bfc811813a8dc103d076f842b3597deca638ff09de18553146f79807"
    end
  end

  def install
    bin.install "tndl"
    generate_completions_from_executable(bin/"tndl", "completions")
  end

  test do
    assert_equal "tndl #{version}", shell_output("#{bin}/tndl --version").strip
    assert_match "catalogue", shell_output("#{bin}/tndl --help")
  end
end
