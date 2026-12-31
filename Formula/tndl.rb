class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.142"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.142/tndl-0.1.142-aarch64-apple-darwin.tar.gz"
      sha256 "dba625cc2ed84809cbf76c89832ccff5ea0f6458c5cebce1d6d843e8a8137494"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.142/tndl-0.1.142-x86_64-apple-darwin.tar.gz"
      sha256 "7a6ee5c8c85bc600d382cb17984ac33f5d6acfc22cdc7f1b89905a4785aaaf7d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.142/tndl-0.1.142-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c23f8c0159a4fba665d865777ae7f8737e824f10480645c002df477b6feb62c"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.142/tndl-0.1.142-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6f2f2004108e46afe21842f1f4086c8553d5213e474c33fd11cfbb158c002537"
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
