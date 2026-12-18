class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.108"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.108/tndl-0.1.108-aarch64-apple-darwin.tar.gz"
      sha256 "cdc931f2ac39a61766e12aa9bda38d8120f79a1db8848406e2b41a87e9ef8c9d"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.108/tndl-0.1.108-x86_64-apple-darwin.tar.gz"
      sha256 "bbf072d5faeade12f416353af2d7b687d4de13290dfa32726d85e3ad8312890e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.108/tndl-0.1.108-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e8dbf18bc8f267b9ade2b765dfb9014a369c1e0fa3cc2bb5c7dd3899b03e9da"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.108/tndl-0.1.108-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f5b7d8251efe033685f44bf53f70cc955b24aba2bba57feaac16baca7e8b5593"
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
