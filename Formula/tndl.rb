class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.115"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.115/tndl-0.1.115-aarch64-apple-darwin.tar.gz"
      sha256 "ff86c453f985270967c094f91abacf9b949d7deb53a30fbb761ddb0f1eda24ff"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.115/tndl-0.1.115-x86_64-apple-darwin.tar.gz"
      sha256 "0e6a200e3a9a28bc121cabf7f436c1e6c8a20c44de770f0a487b49012eb5f641"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.115/tndl-0.1.115-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eab69e875c169d876c7f51454075667ef4af8cffe21be5f0f9b7f9bbf0a95caa"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.115/tndl-0.1.115-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2b65493d5b66f90d7e81e65f8faaed955f747406be028384d7eb2fdec3ba0d2"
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
