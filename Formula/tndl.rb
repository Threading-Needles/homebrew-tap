class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.128"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.128/tndl-0.1.128-aarch64-apple-darwin.tar.gz"
      sha256 "7607baf6209af2880ff82b1c98306da637cb02849f8b7d99f35e16b80f8e01ba"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.128/tndl-0.1.128-x86_64-apple-darwin.tar.gz"
      sha256 "8ccb15f3c6aef366617529d62d49116bfcef65f74d067b2a342fcf97edf32d71"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.128/tndl-0.1.128-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "00dfaad1361b37dad3712450f7ae3a75d8b6daab4f15e3304c050c91b8eb5ea8"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.128/tndl-0.1.128-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d22e191b358cf2ee74e93d4cdbfe5d14e202c4e2d6d77d64032cf5ccda57aed"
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
