class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.107"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.107/tndl-0.1.107-aarch64-apple-darwin.tar.gz"
      sha256 "721d2a655dccfb8edbe2baef2725ca08c35294d2ede2d0a04a23718dd4940d08"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.107/tndl-0.1.107-x86_64-apple-darwin.tar.gz"
      sha256 "e3a76a4f8c48c3ec27ccc3597f0e7b8716801b6baa0efe4a1ea988ce00685c06"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.107/tndl-0.1.107-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de0346a8f6d2d57aa0468bec5216dd32c2b682ba7f12b2d36c62d457cc8bc2dc"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.107/tndl-0.1.107-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bf094817a2b3e04f9cae471db3379f41c13406ab2f0faa70a0e7f6335431a6a9"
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
