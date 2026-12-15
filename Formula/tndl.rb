class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.102"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.102/tndl-0.1.102-aarch64-apple-darwin.tar.gz"
      sha256 "97ced302b84600ccefd3886854732e092a38df0aa66cd49be367c097e2c0b517"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.102/tndl-0.1.102-x86_64-apple-darwin.tar.gz"
      sha256 "6bbc63860333d1f9438ab867498957c8f261ff130f27662736219385b53d01f4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.102/tndl-0.1.102-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9343d9401d8ea6f4e47021f8c5e198a611a932bd20e1b6e11f95b4bcf48cef9c"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.102/tndl-0.1.102-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa2fc13bf8376aa599d4ad83485d2af87e33b4549f68c0cf30bd3c43661d564c"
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
