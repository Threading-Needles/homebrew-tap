class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.134"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.134/tndl-0.1.134-aarch64-apple-darwin.tar.gz"
      sha256 "d0f1a53950d5c004c0c6aa5efb09650600fb15e40529916fb9b7eaae693f797a"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.134/tndl-0.1.134-x86_64-apple-darwin.tar.gz"
      sha256 "829f446f5353fef6cbc28613105c245bcf4ff96e300e2a262b24c6a6e43ee2b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.134/tndl-0.1.134-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ad79385f32f0f27f8cf8867fda3c346f7438220a698ddb993e9a9fb72f35d4a2"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.134/tndl-0.1.134-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c48aa72fc072368cd5f92a12c0f3ebcdcad5e5395efd70bf292fb3254754427b"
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
