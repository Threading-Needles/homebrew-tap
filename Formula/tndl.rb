class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.99"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.99/tndl-0.1.99-aarch64-apple-darwin.tar.gz"
      sha256 "8ce856a32a9d8ca24c41721f240ab0ca4b3ccb3902dc50774dbf790b48b5962e"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.99/tndl-0.1.99-x86_64-apple-darwin.tar.gz"
      sha256 "95b2d0ef09a0b80ebe4ca4d6ef7863c836db61415fcdc236da4660771b669689"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.99/tndl-0.1.99-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d6f89ba341e0f0005c3e23554fd421ca812bdea5e931cbe5bee9ce8c705524cd"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.99/tndl-0.1.99-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "109af482b7273eda1883621b5137cd42a7f3d457c8922203eb86d2cf1b7cad25"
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
