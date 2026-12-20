class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.112"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.112/tndl-0.1.112-aarch64-apple-darwin.tar.gz"
      sha256 "c5eae5146bccc70f4afee25a4602e999280c832932a38fd322d81dcadae5a976"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.112/tndl-0.1.112-x86_64-apple-darwin.tar.gz"
      sha256 "30a8083a2e8dbe3ee25680f055a05d17fd7ac3445bf0cbd6ace91617b6f291e3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.112/tndl-0.1.112-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1e16f92f3954a7b7534d3d0a070c05ed5c3f04ac69afc8505b0592ee09e7d0f9"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.112/tndl-0.1.112-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3dfaba15a7ff66ff2be3794148fc776198c2c92c673bd0b2fda6124252f0cd8e"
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
