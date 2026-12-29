class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.137"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.137/tndl-0.1.137-aarch64-apple-darwin.tar.gz"
      sha256 "789239f41ba69f9a0032b45a0522fc55198f8ae75cdec4eccac4f26c2520d639"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.137/tndl-0.1.137-x86_64-apple-darwin.tar.gz"
      sha256 "325608b3d769d9d2c6a860c0ca5025dfeb7795e927e54ad6a6e0a5f3f0f600da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.137/tndl-0.1.137-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e0d6293d60da5b52e293744098f5dffa117fb0ad57df4f0eea91ee699440d18"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.137/tndl-0.1.137-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2851ccab5c68ded7eec70f993e25cd4e5658a66619b0ad3a93ba63f3c7703409"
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
