class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.79"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.79/tndl-0.1.79-aarch64-apple-darwin.tar.gz"
      sha256 "4639657d1d3148342eaa88d7406837bf979a15206b86f0c5ec0255cde982e25d"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.79/tndl-0.1.79-x86_64-apple-darwin.tar.gz"
      sha256 "cdc584b2e33e0b3be7056089214e5446f89683e30784ef92c9fa4ec7afca1bfa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.79/tndl-0.1.79-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dcf5c832a1d7ba811e96170f12df32ef70450aaf2e02cf64b4a03d36b27d57b9"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.79/tndl-0.1.79-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1f0fb9149514693c241f26af8a6a82156549ad4428b56545cc0c37b27305c79e"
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
