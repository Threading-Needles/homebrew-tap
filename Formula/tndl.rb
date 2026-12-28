class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.132"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.132/tndl-0.1.132-aarch64-apple-darwin.tar.gz"
      sha256 "a2c8d13e4488bcc11f4ad5b329fe37cf1f14471859d314647529aa2ca4a804d1"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.132/tndl-0.1.132-x86_64-apple-darwin.tar.gz"
      sha256 "2c036db6cd0d724cb5db7d28d492ab6086f55955b35ff3ff7606e7628d23ccbb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.132/tndl-0.1.132-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d4b344767da74fa69667f8c0a06d070a45eec08a0a76550ea27dd715e31a95f"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.132/tndl-0.1.132-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "436725dc0ab50e12b46ddaca00783b8987c5cb20eaba91b1caa051226fc7ba76"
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
