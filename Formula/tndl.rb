class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.81"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.81/tndl-0.1.81-aarch64-apple-darwin.tar.gz"
      sha256 "86258ce6687f528d172758080d8d1c529d30a8620e3be61809435561c6958a51"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.81/tndl-0.1.81-x86_64-apple-darwin.tar.gz"
      sha256 "b8f12bc57159c8ed226048586329c743a8296efd72bb548935d5d50a2b2c9fa7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.81/tndl-0.1.81-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30cf4e9b80c7b07011eb0e5855d9f4a330e4c922f5d90c0105bf72f70437b834"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.81/tndl-0.1.81-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f16f24288db57a62e5de63e8db786623197b40ae6a8286dad4ca608a80a98695"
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
