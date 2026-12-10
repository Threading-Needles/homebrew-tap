class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.91"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.91/tndl-0.1.91-aarch64-apple-darwin.tar.gz"
      sha256 "d9836967e7173589b65ada3233d24e24c17282b1b8525e2ef2c58d07d8d1e18a"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.91/tndl-0.1.91-x86_64-apple-darwin.tar.gz"
      sha256 "c86fe90d5eb209cfda954c00a8f33c4c76dc5345b0b10c496b9f6567f6e9b908"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.91/tndl-0.1.91-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2965fcbbe5930943593f82ecf35b503a420473ab302758902b60e10739a58e2e"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.91/tndl-0.1.91-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a7de29dcbd68d439c10cf0d216c9de69c60f1c48119028a42fc891ab248f91c"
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
