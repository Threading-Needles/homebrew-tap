class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.101"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.101/tndl-0.1.101-aarch64-apple-darwin.tar.gz"
      sha256 "7e0a1b495d6d2e30ee6ab88db4740fc9100a1d0808ce9e63c38cfae3fff21300"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.101/tndl-0.1.101-x86_64-apple-darwin.tar.gz"
      sha256 "3a1c7ee93f4d3669c2b300f0f3d109dd110c1c854a5bb4d6d2741466ffea89ff"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.101/tndl-0.1.101-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd7b0563fe35f69252fd64da050a8c357b88eb54c80ac55fafc2802c190f5f41"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.101/tndl-0.1.101-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea03aadc6e06988c8ac8fb4d75a1ccbea60e699daa06deeaa163ff84ad4db530"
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
