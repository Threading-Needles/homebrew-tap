class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.125"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.125/tndl-0.1.125-aarch64-apple-darwin.tar.gz"
      sha256 "46a2258d3a8804a6764542144ac14bce4852de10f05bf4afebe8d1b1ff9ce087"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.125/tndl-0.1.125-x86_64-apple-darwin.tar.gz"
      sha256 "e987f8d57aa537613128bb10cecc54ce9191b37d0e7d26ad876f6a69d43d33cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.125/tndl-0.1.125-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9ce006ddd6cd0aaf5569de75fde20346517cf225fdf6849ed7d1aedc80f20ac8"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.125/tndl-0.1.125-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a3b93c4b9c09bb856fb8402c263c88ceac79ed4342b126f81c8c53e46e17287"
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
