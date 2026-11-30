class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.74"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.74/tndl-0.1.74-aarch64-apple-darwin.tar.gz"
      sha256 "af049dca2cec5bb07ae16d410af0bc54e30bc5f507e04b60deb9d9ddad008911"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.74/tndl-0.1.74-x86_64-apple-darwin.tar.gz"
      sha256 "0dd0b68966d8a9eb0a051e353591abc55b049fb66bdbf7d9b7c95aebc59c38f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.74/tndl-0.1.74-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a3a6be01d9675a4bd877a6c6d6d1381bcd903792a6372f1fb9dcf44db2a7de29"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.74/tndl-0.1.74-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11c246273f718696a03e53e7dfa5ce113b4c113286908cdc6989aa81a5e924ab"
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
