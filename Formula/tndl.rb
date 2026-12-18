class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.109"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.109/tndl-0.1.109-aarch64-apple-darwin.tar.gz"
      sha256 "b3c00cb1682b9481859f06dcbcda5836e193fcfec449acdc4da6eb2745f82302"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.109/tndl-0.1.109-x86_64-apple-darwin.tar.gz"
      sha256 "10804af8701bb5f72f170629127af1a59806a697ffa425d2df69729c8125a03e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.109/tndl-0.1.109-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad66ed41fa398defc59e7de84ac7154f1629160ce5b37039befb30a874d15b37"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.109/tndl-0.1.109-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0f9b4d3265ed0feab84640c1e1c2303d215b9d3093e0c072e6ddae1bc2807784"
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
