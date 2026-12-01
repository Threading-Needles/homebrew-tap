class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.82"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.82/tndl-0.1.82-aarch64-apple-darwin.tar.gz"
      sha256 "2d6131c24e476fa3b4ee6db6f7f0a8e1c957be655316976e33821f49e48bea9c"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.82/tndl-0.1.82-x86_64-apple-darwin.tar.gz"
      sha256 "227daeca75bfecb5359e5a1f7d83e2aba798b058e88d2e6d41b15ea4616c1b5d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.82/tndl-0.1.82-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d9badd584b9d62251ca447310e4ec477d427b7f296e655b81bea92d804532b1d"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.82/tndl-0.1.82-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "46ac4c350eb08a66bc413a2e6aac6128bb1c03d88bd9316cfbebaeb3e93dcc2e"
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
