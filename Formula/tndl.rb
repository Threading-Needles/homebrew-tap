class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.83"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.83/tndl-0.1.83-aarch64-apple-darwin.tar.gz"
      sha256 "1da3e927b5a3b07796e67c0fdb69ce56a9dfff7ffdc02e733c9b8a94b927d62d"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.83/tndl-0.1.83-x86_64-apple-darwin.tar.gz"
      sha256 "461a419f154efd231e3608fbb7fd7cb20e6bcd50e063a8a8312e68c7257378bd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.83/tndl-0.1.83-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7b7df60863e59510f600c3a9d9e6e605946c01393b290412ebce0e5b0ffa1b5d"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.83/tndl-0.1.83-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5d8aff8ea1399981378287a1960e086f7df5b9ba32fc644eb46aedebdce3d2ca"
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
