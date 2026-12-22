class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.120"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.120/tndl-0.1.120-aarch64-apple-darwin.tar.gz"
      sha256 "f846e901ed4e7c4166985b4664f69d5e21f81a208df175278e67e68b988b7a4c"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.120/tndl-0.1.120-x86_64-apple-darwin.tar.gz"
      sha256 "0399c446e8cbb470674b8753c6f36fca40bbb18b44a27424ec92826eeb8a0a3b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.120/tndl-0.1.120-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb2b83ebf4de47ce2c72890325840a79fcbbfebc9b1f1d6c0a2415ae7c58cd6f"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.120/tndl-0.1.120-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1e7a644994c9e13a561d924fea2f15d872167f1d5d7a379e21bd276396c1ca0d"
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
