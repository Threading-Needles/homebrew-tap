class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.131"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.131/tndl-0.1.131-aarch64-apple-darwin.tar.gz"
      sha256 "f6d05096c28b9b58e2fe3fedb380903b6dbd64e2b936bc83e701e953cf33fc67"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.131/tndl-0.1.131-x86_64-apple-darwin.tar.gz"
      sha256 "dd896f3b8e7a08fb7fda4d4659ef57d62edb0e4f675bd1aea32306da1e591256"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.131/tndl-0.1.131-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "98e2610c541d6e6fee726177eb08eef02114a6cb999fd77f8f120dcfcba7a6e5"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.131/tndl-0.1.131-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5614573bbb0bf58b7d76d6a3bf32c32337ec5f03ec8e01ffe6eeff692a05a52f"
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
