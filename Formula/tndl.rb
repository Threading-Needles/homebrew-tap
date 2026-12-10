class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.93"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.93/tndl-0.1.93-aarch64-apple-darwin.tar.gz"
      sha256 "0bb6499ace17e44c3bb0697f82203a953fd0ccb39bae16fb6923e05776ad4ca9"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.93/tndl-0.1.93-x86_64-apple-darwin.tar.gz"
      sha256 "d4b69c5e2ae9e092c433aac893b21cf0761d960ebd7b204cc524b91a62e9d358"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.93/tndl-0.1.93-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b56328103dfc69bf46c42ce8e73c2f6291352c0300fd790d15a7bac89e2ce438"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.93/tndl-0.1.93-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "fc4bda07a3d17f7ebcec85a46b4089cfdc76c62371ef2faeac7c8db912fdacb4"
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
