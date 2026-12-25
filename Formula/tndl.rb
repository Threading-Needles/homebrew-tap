class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.130"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.130/tndl-0.1.130-aarch64-apple-darwin.tar.gz"
      sha256 "c92d72fdd28767e74a6cd74c6df16310a62eb9531e19deb52960fb51dd8ac10a"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.130/tndl-0.1.130-x86_64-apple-darwin.tar.gz"
      sha256 "6607cdd0949b7b1f88fd20d7ade10bd75ffc8255f53f5588bae22b08272d0e12"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.130/tndl-0.1.130-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d750b363ecfdcdcc9a1fa59a8fa42490c78ad47f5df44fd5b24b742f769e6709"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.130/tndl-0.1.130-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5fb7475c39a5adb08dbfc6e5809429e55e2262d3b5a2544a5e3bff93c7efe59d"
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
