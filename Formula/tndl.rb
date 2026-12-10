class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.92"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.92/tndl-0.1.92-aarch64-apple-darwin.tar.gz"
      sha256 "12cab4c709d45f16082493b9d7fec742e460432e0febd2940866f4e76b668c4f"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.92/tndl-0.1.92-x86_64-apple-darwin.tar.gz"
      sha256 "6a85486934cc8d554eff3c92f38f40e223cfb9b590ec92bc2edecdcecddebc31"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.92/tndl-0.1.92-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a43c51f7568da67221323d6c1e27af14eef858c0da52ef29d039f48eaa98ee33"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.92/tndl-0.1.92-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0ad5bad55f8680e5cffc7e496488af55e3b7b5a170f01aeb55ac574bb33ac963"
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
