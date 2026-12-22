class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.117"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.117/tndl-0.1.117-aarch64-apple-darwin.tar.gz"
      sha256 "494ec6c8bac44f88e8180b887a23580984fedadcd728109e5f12b55e04711592"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.117/tndl-0.1.117-x86_64-apple-darwin.tar.gz"
      sha256 "1b08c69cfdbb5428f5f6baea8a366c5dbfff9841e8a27a0447893d101acb5b7f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.117/tndl-0.1.117-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b9915811d8689b65027305a07382076b20b2f5d37d31237d9baf45680198c097"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.117/tndl-0.1.117-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "32a09596f2a1bb2141f4b8b3063aad16d3611ba26ab77d030d9ad773425b4a28"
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
