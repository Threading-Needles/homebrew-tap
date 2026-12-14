class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.100"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.100/tndl-0.1.100-aarch64-apple-darwin.tar.gz"
      sha256 "e484565e190a761f4bf3f3f8d4a8fa83c5d1e4695dc8679dd1a97e7882c3c7b4"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.100/tndl-0.1.100-x86_64-apple-darwin.tar.gz"
      sha256 "51a3995392d8402075fa673f237f9271c7c932c8545a5f82082ed06e5de418ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.100/tndl-0.1.100-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad40e5b0e0c1d88513777518ef6c355a6f4e18d572fff5d24bab894ff5eca565"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.100/tndl-0.1.100-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a990b59111ce7cb1d4cde700c3a61ebe4e69728e03e1a67b465c827aa83bb473"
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
