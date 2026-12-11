class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.96"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.96/tndl-0.1.96-aarch64-apple-darwin.tar.gz"
      sha256 "3559111515ba5cbc5914adaaaa6f3f77c39134ef953cab6ab930d2ab580e0d44"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.96/tndl-0.1.96-x86_64-apple-darwin.tar.gz"
      sha256 "1f5e77e0bc1289a9472d9a86ac05e83dc1cbcaf27f753bc42855824dfda80a17"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.96/tndl-0.1.96-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e0b0f2c46f94628cd5ec5248d89f563e0862c84fee8e79623c7f18d20b8453d9"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.96/tndl-0.1.96-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2f5fb0c51d83968d4d2ccf0f047cddab6e41435599a1e13058d8dd707fd4bd31"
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
