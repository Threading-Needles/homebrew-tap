class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.89"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.89/tndl-0.1.89-aarch64-apple-darwin.tar.gz"
      sha256 "44f1fd58e61585d3746528f4ef52f4e515d11b7134b1e6acbec8b06a8b0c5453"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.89/tndl-0.1.89-x86_64-apple-darwin.tar.gz"
      sha256 "c53d569d1f938f99e3eed0a7540a8741482a8309ac647e046b0adbbc013ea805"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.89/tndl-0.1.89-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8cc0e660cbedf51195005c2f0ce6b767903ebacaa9a474a26b1a3a2a5c44f0b7"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.89/tndl-0.1.89-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4e607af725278249082d452d0754cea21ef810514fee60d5ccd4d94e864d6abc"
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
