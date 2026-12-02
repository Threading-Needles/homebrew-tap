class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.84"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.84/tndl-0.1.84-aarch64-apple-darwin.tar.gz"
      sha256 "ae60e2210ea7d9b22c924252264216a615e4c546648f755fcfb0f65c7b7820dd"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.84/tndl-0.1.84-x86_64-apple-darwin.tar.gz"
      sha256 "3e40f47c518b7e5514cc6b483587da44a410db50974bfde95a13162e7638e192"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.84/tndl-0.1.84-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc7ff6b98b2af426e22d565542f0c11c4eb7e9c7f6aa8cf0894b442d032aab05"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.84/tndl-0.1.84-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc74f04f752e46a16a8db770ee498f9b59336960927e43bead2b1ec46f1d5715"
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
