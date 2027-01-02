class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.144"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.144/tndl-0.1.144-aarch64-apple-darwin.tar.gz"
      sha256 "93d88bd414544e3860a2a9ab5b6675a286c178f6d45a97892dec50a2a7e96eaa"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.144/tndl-0.1.144-x86_64-apple-darwin.tar.gz"
      sha256 "b015bc82b798b780974169fa68d45b69d87a95852f0f6cb35fec22170ec0687a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.144/tndl-0.1.144-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8173c64357753866a63e59e113c044f0e5cd91dad3c0bc7cd5177f3bc0675b1f"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.144/tndl-0.1.144-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b12fdb2760a439d81877706742f58a6715a50780eb97fcf8bd5bac1449666544"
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
