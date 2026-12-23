class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.126"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.126/tndl-0.1.126-aarch64-apple-darwin.tar.gz"
      sha256 "3c99d4582d8ee482e47edbb1e12631527ba6ed00a4203c4e779d11cf67710143"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.126/tndl-0.1.126-x86_64-apple-darwin.tar.gz"
      sha256 "c16b65aa385b98ff859b62bfd569dcaa9a82bd81048f7fd82b91e683e1c2c043"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.126/tndl-0.1.126-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ccd2e7d33417882caf8c7e4fb13712aaad25ba9db63f30d1db6792942c02581"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.126/tndl-0.1.126-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3aba16f8f1399632b3f9c508fbe202774a7c4e0ac1a1b38c83e2159b4e660559"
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
