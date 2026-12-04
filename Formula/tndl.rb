class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.86"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.86/tndl-0.1.86-aarch64-apple-darwin.tar.gz"
      sha256 "1d043fb36123e6170627eca53668f0a77db6977a4bd6f8a30b571aac25b2295c"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.86/tndl-0.1.86-x86_64-apple-darwin.tar.gz"
      sha256 "a12110c9794db9c57d57a704220db635f137d067d35642cbeee72b0f4d8189b9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.86/tndl-0.1.86-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "90ad92190fb082f933a066f27f49d2e712fb985b8c6159b5b91f4d966c9f6a30"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.86/tndl-0.1.86-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b04c66508a619d1263ae52f9c7d03718f6b41229315517bd1e375c6b93b698b7"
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
