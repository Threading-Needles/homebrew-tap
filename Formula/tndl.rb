class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.123"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.123/tndl-0.1.123-aarch64-apple-darwin.tar.gz"
      sha256 "bcc9f65847481605ce74077f0f60f9770099f534162d4f4e52f8d7b9a6e66ab9"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.123/tndl-0.1.123-x86_64-apple-darwin.tar.gz"
      sha256 "a9f24c4956000b47e44829936191729b44d9f1c572bd78dd602a34f4da94d676"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.123/tndl-0.1.123-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "991d52165aca155b2e1ee878cdada3eece302f8102696ecddfc4c90bb3be712d"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.123/tndl-0.1.123-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b7ab75431c144541317f0d12705b65e0a89bddefb605f22893dc83b208bb899"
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
