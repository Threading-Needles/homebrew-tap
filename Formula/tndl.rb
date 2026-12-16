class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.105"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.105/tndl-0.1.105-aarch64-apple-darwin.tar.gz"
      sha256 "c832fa67862c1d86fcecbdf405faf4d3b4833475a85c836c09a05af1280d2c0d"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.105/tndl-0.1.105-x86_64-apple-darwin.tar.gz"
      sha256 "02d740d10f1a9a7e862025f7284660bb9f19e5899ecf33789d59920fe4858edc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.105/tndl-0.1.105-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e4ea5d3bf13e792c3df2920fd99bd2c8014a08dceea120970fe3096ffb1e4760"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.105/tndl-0.1.105-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf7d9f308ca0ac685a82673ceb9491f885daa66470b512a341eb4abcd9a70be3"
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
