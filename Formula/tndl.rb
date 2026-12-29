class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.136"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.136/tndl-0.1.136-aarch64-apple-darwin.tar.gz"
      sha256 "ebdf7404ec396f813681dbdb6b6cf5eecc014cc21b49ba0f7d00a82b256bef6b"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.136/tndl-0.1.136-x86_64-apple-darwin.tar.gz"
      sha256 "1175cfbe9cdb2d9706c8a7429e31b90d1e02bb14fde2826ee2373785e59a3514"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.136/tndl-0.1.136-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f426b305c96594a1f77f3a32c9f4ea4c922aecd998cc7c2c253ac2d23f27c3e"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.136/tndl-0.1.136-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f83c1c7d904e8dab6caada409499b3d9c80fb516567b1c117ec129cd3994485e"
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
