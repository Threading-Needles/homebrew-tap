class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.103"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.103/tndl-0.1.103-aarch64-apple-darwin.tar.gz"
      sha256 "a391ef3df01262436efc399a47a1c8758e18629430d7ab7b2d844c60c6c62f61"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.103/tndl-0.1.103-x86_64-apple-darwin.tar.gz"
      sha256 "aea9c72898437757cad498ee13cac1b365447acb5170e1f41f72d881a5fbadf1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.103/tndl-0.1.103-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f39e00eb9209926a177148c3de9f9c15191959f7ca24cb792e9a4c15e8573591"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.103/tndl-0.1.103-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fa4f6b415ff763e577212b8c10cfa8f1a6e1ca317b8c09c60ba837eb568d0322"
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
