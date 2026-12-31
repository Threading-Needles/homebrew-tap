class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.140"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.140/tndl-0.1.140-aarch64-apple-darwin.tar.gz"
      sha256 "7c0d75828fc80e40ed9868d1df63b3a9ece0d82f05524c68a5cb8aa766d597ff"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.140/tndl-0.1.140-x86_64-apple-darwin.tar.gz"
      sha256 "f9b69b810071c896463098f29faddb372dd8d720d0f44d19b49b837e8fe4d6e9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.140/tndl-0.1.140-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26d5bb4f62cdf777701a0a48ce0da7d5f9e923708c06e7818ade77de3d62d4ba"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.140/tndl-0.1.140-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2a7a4f357d712ed4040decfbe218c54be34aa15fc2929e980a6bad0a140d90c4"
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
