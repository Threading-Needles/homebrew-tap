class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.133"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.133/tndl-0.1.133-aarch64-apple-darwin.tar.gz"
      sha256 "9ba9479e4be2393f9dd6a5681c77060495ff49b69c4bed295c25782c029a6a19"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.133/tndl-0.1.133-x86_64-apple-darwin.tar.gz"
      sha256 "7e9b9e107684b69be09b1ad6b6db7aacde992d00b2c51a8f8da502ecfe884910"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.133/tndl-0.1.133-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39632ecfe287c0737a5374539a70a6102bc774dceb52f6015f29e34d75a787f6"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.133/tndl-0.1.133-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a84f189203827e2db4dc098137837dd93f418dbaeeb7cb6a4f7b42843f5cdb4c"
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
