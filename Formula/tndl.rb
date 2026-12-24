class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.129"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.129/tndl-0.1.129-aarch64-apple-darwin.tar.gz"
      sha256 "af5d20c9e722dee088ad6b0ece4aecbe4e5c01661a3fb347e13ce00fd2c9788f"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.129/tndl-0.1.129-x86_64-apple-darwin.tar.gz"
      sha256 "57873b939bc8b10f26c599d08c664511d8d9394ac9c2bf2811e6338b3165d99e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.129/tndl-0.1.129-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4048fd22238b2c8a54925064c713c801b518531cc34ed7938cba453752693f3c"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.129/tndl-0.1.129-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "893ef275d0350fb06c1abe5d7780090648e2cd6c25b76c1cee21b89e500cfcec"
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
