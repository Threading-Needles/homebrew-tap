class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.124"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.124/tndl-0.1.124-aarch64-apple-darwin.tar.gz"
      sha256 "23320150f6658c895ddcbee8381f1cb49dfb7346c65519833956dedf0ff9ba08"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.124/tndl-0.1.124-x86_64-apple-darwin.tar.gz"
      sha256 "0ac08025b3095ec9081083961fe1bef3ba594da7dd6ef3181f4336611cd325ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.124/tndl-0.1.124-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "27ffdbf28cabebc583a9939badbd70ab4804f20863f1f9353eda49616ecfc0e3"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.124/tndl-0.1.124-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7dab960ae96862cb03299263a86d250ca113e3933f99d28299abae1a0bd2bdc7"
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
