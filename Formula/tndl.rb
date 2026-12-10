class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.94"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.94/tndl-0.1.94-aarch64-apple-darwin.tar.gz"
      sha256 "022ce3b48a5e06bf0a6bcef45dae996175a0fe97bc767bf9e92e5f9797e2842b"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.94/tndl-0.1.94-x86_64-apple-darwin.tar.gz"
      sha256 "abc32b0177de505a56dd3a292f58afbc168f995fd55a3b9654a404a48c087c7e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.94/tndl-0.1.94-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8c1feae65a845a023365231e00dc07c6fd80dbdcba268ac4ddaeacf71c84e17"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.94/tndl-0.1.94-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc192ee49317b72adeda2d7fdb3cf23980aa0f5d08149fbf8ecdce26fb983b95"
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
