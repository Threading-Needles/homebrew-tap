class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.80"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.80/tndl-0.1.80-aarch64-apple-darwin.tar.gz"
      sha256 "84c2d205049b47cec9a22cdf715692368399bcb1e766fe937f82e81ed30360e2"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.80/tndl-0.1.80-x86_64-apple-darwin.tar.gz"
      sha256 "0cdbc79b32670b87f77b3e2f46dcb98286bc841ff8373a6c6bd3681d4c9c6a0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.80/tndl-0.1.80-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "58a94d7ef40e186e6adaa4c1c006242299cf5051e634dc51d59de58c626d3cfb"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.80/tndl-0.1.80-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b5d7e7af313c7858f2a9b736b3d194cb3548aa17c8650a3cedb1b15d28696cb5"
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
