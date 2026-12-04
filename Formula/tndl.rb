class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.88"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.88/tndl-0.1.88-aarch64-apple-darwin.tar.gz"
      sha256 "0af969ff670075a63e4cc2bce64006faf61c99cef1d79c02c2546d30d3691497"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.88/tndl-0.1.88-x86_64-apple-darwin.tar.gz"
      sha256 "e3aae6c82932b3e32853a03d1fd71e517c90d59707d009f8d7345c95735405e8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.88/tndl-0.1.88-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f6cf847252896ae6b3c7a8ba4246097f402a97af7aa94218f342c6513f0b012"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.88/tndl-0.1.88-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "78ee49c8fa3672acbc181d6e215637dff98f20c7eb1610bd39ab1a93936fe660"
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
