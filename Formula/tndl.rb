class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.119"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.119/tndl-0.1.119-aarch64-apple-darwin.tar.gz"
      sha256 "9f4860e3ecc3321abe80d536cf98f66cd0fe811c2b0c2e39ec7389ce25f5cf17"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.119/tndl-0.1.119-x86_64-apple-darwin.tar.gz"
      sha256 "8728ee6523d83590ee758183fc4312fe580e5afb755a43fea6c284f351c80250"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.119/tndl-0.1.119-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "78f033540d0ddb06c64509e9e4797ac72ca4b57c06e38e095928605033a32120"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.119/tndl-0.1.119-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d5c45939bcd38687b03a6216842affa61e103138f0a876846f51fdfe181e060"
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
