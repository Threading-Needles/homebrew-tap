class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.85"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.85/tndl-0.1.85-aarch64-apple-darwin.tar.gz"
      sha256 "add888a541708fb54ec8b80c4d85bf158f656c01b75606b1f828762ae51fb2c8"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.85/tndl-0.1.85-x86_64-apple-darwin.tar.gz"
      sha256 "335908b7827bf9d041e5b47c259cb9437f0da57a3861e889e1595febcbe48bb7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.85/tndl-0.1.85-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "152769f24f3d6643764c1dda5cc0220a414a5a8244574ddd65bef7faae561dcb"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.85/tndl-0.1.85-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b78ae0de2641cda069742d29ee469bcec2ff74a64ae95c37178c3919e51006c6"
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
