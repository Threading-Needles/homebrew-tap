class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.122"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.122/tndl-0.1.122-aarch64-apple-darwin.tar.gz"
      sha256 "fbdf06583cbc6631b98e6647ffe31c59c798cb5c172188a9efd10e95f2353ef2"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.122/tndl-0.1.122-x86_64-apple-darwin.tar.gz"
      sha256 "e65c3973aa639664d0b1a8446fccd52f35a050bd6c290bb4ed592bbcc47d2d70"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.122/tndl-0.1.122-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "eb8bb51b9f113a8bb54bd96ab41884c288b6ad511654658b37c76d374543fb41"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.122/tndl-0.1.122-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "279a8223568c933b55017ca6b4d0e511f94f3cb63684e302968f1dd58aadc0ee"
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
