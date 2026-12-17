class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.106"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.106/tndl-0.1.106-aarch64-apple-darwin.tar.gz"
      sha256 "2e60a84ee7a9b810a309ce5b81a12f6aed044a37ff17e0b1e5eca496520dec1c"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.106/tndl-0.1.106-x86_64-apple-darwin.tar.gz"
      sha256 "e8618b2187cb0686fcc04f8a829ac8cf01b8b1de413f0e4a864a8219a01c7914"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.106/tndl-0.1.106-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2eb62e023ec76a85204075ac315ea25ee447b4295e220863e19a9c8163cdea6"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.106/tndl-0.1.106-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f32523f6edcb78934d02ef1c5c8d6d0ca8215309b94e5cd7847a1adf655197df"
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
