class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.104"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.104/tndl-0.1.104-aarch64-apple-darwin.tar.gz"
      sha256 "218a9883f20acac671bb7fa8f115af07600651be2e864720c17adcbc53e6b8f9"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.104/tndl-0.1.104-x86_64-apple-darwin.tar.gz"
      sha256 "66ddc550cb3ae2d28019fc77d45b5e79d09572ade0cdf3249b6261310030d88b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.104/tndl-0.1.104-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5fe443312799169e2bf65b01449506b80100658f37b9d5ba99d2767ce29fbf45"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.104/tndl-0.1.104-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30205b225ee688d193d50198c87cdacaa5ab8db25438865fe973f955c5b1df80"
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
