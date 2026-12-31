class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.139"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.139/tndl-0.1.139-aarch64-apple-darwin.tar.gz"
      sha256 "c7f6f8160ad67258a8312d58739f099e85000b4a0f4244804feb1fcd505088e9"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.139/tndl-0.1.139-x86_64-apple-darwin.tar.gz"
      sha256 "8a09ae8f80271a9ddfcbba48694a1179ef06e35116d3a47023243a0b54e2e48d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.139/tndl-0.1.139-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2d02b84708ffa8b3e1b32f4469156c7fb918ff0d378b30544f27eb244e194f56"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.139/tndl-0.1.139-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0a0b65c1e7ea9fd40bfe2bf4a98bf3c0472cc009f4d704d413512e41460bacc"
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
