class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.127"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.127/tndl-0.1.127-aarch64-apple-darwin.tar.gz"
      sha256 "b99b1ad510b98e155596bb1005a5649a6a1800a4aadc47e8deb716d5f4c775ad"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.127/tndl-0.1.127-x86_64-apple-darwin.tar.gz"
      sha256 "2e4773ffa5da4b512bb4fe4b27b70b37b06290b6e213c7c69c941cff42cb6aa5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.127/tndl-0.1.127-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0e763e1cea14bd46d41f3bd27ac8149134caf4a296e6a90d5c157a2cf5f2f279"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.127/tndl-0.1.127-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dce29db22fc4bc36af54f709b41b5817beefa41395e2a27df3defbdb6ddb8459"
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
