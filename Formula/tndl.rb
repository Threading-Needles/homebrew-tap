class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.78"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.78/tndl-0.1.78-aarch64-apple-darwin.tar.gz"
      sha256 "7eb755276c20bed43e7cf6cfd428008492faf4f65e96bad62ed15800e85ef4c4"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.78/tndl-0.1.78-x86_64-apple-darwin.tar.gz"
      sha256 "ab41f5b782724a523f4e680f637aca86a90011ea2c7615a2c9956da9be17b381"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.78/tndl-0.1.78-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "763493055693faa509f870ea7e1f8e113ce52161517a3e9e792d22cfe0c39330"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.78/tndl-0.1.78-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "840dfde3f02613715f0eea3bf40478e96c2f637e4df8335bb4288d9787407e7a"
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
