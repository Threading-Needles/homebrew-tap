class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.110"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.110/tndl-0.1.110-aarch64-apple-darwin.tar.gz"
      sha256 "aa4c12483759ebd606a10dc879ab75138da7aaa9c7c2e09e849af0143c4f4734"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.110/tndl-0.1.110-x86_64-apple-darwin.tar.gz"
      sha256 "83f126e33ace3ce483aba170f72efe7af311b5b28d3fc24629fa54fb889dbada"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.110/tndl-0.1.110-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "29be1b276949681a778222d22f20ddf8cf4d057cb0c7b0e5195cec39efcf3673"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.110/tndl-0.1.110-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30580e7a196402357feb6a3dbc1e474d4017c5459b585e4277760db5bcc349c2"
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
