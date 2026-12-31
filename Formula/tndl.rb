class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.141"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.141/tndl-0.1.141-aarch64-apple-darwin.tar.gz"
      sha256 "d8f158ebbc3f6ff7ade491ae7a45aa938949729c86432de9a780593b5391b9ad"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.141/tndl-0.1.141-x86_64-apple-darwin.tar.gz"
      sha256 "2d43b04a9f5e5c91cb126ea1459226d14343c014503bcf481daf3589570780ce"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.141/tndl-0.1.141-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d37b7fcc413b62e73897c593e2084147c336876cd7c59736567fe6bbe1a6236e"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.141/tndl-0.1.141-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b95a4974a524f6a0113587bdcd1ed3b3948d434a64a28960c2c615fc11c12d79"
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
