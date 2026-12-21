class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.114"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.114/tndl-0.1.114-aarch64-apple-darwin.tar.gz"
      sha256 "adaa3627470bc02a5a372f3c6b95ebc8fbaa3dfab7b657b534278448a913b452"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.114/tndl-0.1.114-x86_64-apple-darwin.tar.gz"
      sha256 "89a0e7701a847b5674541fc3966be63b1c02a26c08c37a4417a099cc012eb26c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.114/tndl-0.1.114-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5decb7e1ee5a66f2bf9bd4d0d7ca19df382f12cd3a6ce14ce2862d1d7f9769e2"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.114/tndl-0.1.114-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "176f12883d3f6832a290568c5ad825cc446fa7aa9bac714482686c40f00e60fb"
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
