class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.116"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.116/tndl-0.1.116-aarch64-apple-darwin.tar.gz"
      sha256 "ea1146caedf315a05e8fb63a2aeb436e6b4ec4158209b8f057a74f2e8dfcf021"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.116/tndl-0.1.116-x86_64-apple-darwin.tar.gz"
      sha256 "fa36bd99e64f36c4a628df0d560f7b962351541dab476fb6f69a7ef610a2ce30"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.116/tndl-0.1.116-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2b1ae71dfd5769a4fa3d357c5b71fbcc79df9d43283c7e09ead34d1b8b8e76a7"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.116/tndl-0.1.116-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1464913c7538b90e74f867e4199a059f2cf77569a73c1b75756948530d1f0268"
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
