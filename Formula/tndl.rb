class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.113"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.113/tndl-0.1.113-aarch64-apple-darwin.tar.gz"
      sha256 "218c7c241ae11861bff5548be10be82b2106a2552b3e7e64b99323e448eeb9de"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.113/tndl-0.1.113-x86_64-apple-darwin.tar.gz"
      sha256 "fdf189ffb84fa53a2f369a5baf2022b08d7ebf0a401ac1cf16f5f029e2d5cb67"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.113/tndl-0.1.113-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39bd4fac85db9a040bfde91a837c58209a47cb919c5c1e827106c648ae044768"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.113/tndl-0.1.113-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "27966a5169961137c521ae0142c1e733a6150f103e8f62306986de5c6fb1bf3c"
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
