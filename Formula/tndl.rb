class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.90"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.90/tndl-0.1.90-aarch64-apple-darwin.tar.gz"
      sha256 "d2eb6a7e28f6792b57308ba83786c9ea340e6fef9e30111d14523c94ee929222"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.90/tndl-0.1.90-x86_64-apple-darwin.tar.gz"
      sha256 "5d5647b75d3e1e2d4e31176a19739962071b8304e7d971fe4735a8506dc42daf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.90/tndl-0.1.90-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "504253d4d078094e17ea126aa65cbef1d03c663bdc30f08ff0834311ee4b0777"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.90/tndl-0.1.90-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ab1d606d4a9a6995097daed8b64e1d4392294e837a563573279aa3821788c4da"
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
