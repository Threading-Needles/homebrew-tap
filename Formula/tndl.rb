class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.135"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.135/tndl-0.1.135-aarch64-apple-darwin.tar.gz"
      sha256 "72ad6e6c4e6cff0ac2d8a011303e10ffafec074054b07246ebb080a0175eef0b"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.135/tndl-0.1.135-x86_64-apple-darwin.tar.gz"
      sha256 "bda587b1a9f95057c3c513f94f607ba9174a28258d0e524627320f5eab9afcb8"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.135/tndl-0.1.135-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "53bf51ad2c585438aace1be8249e74325810c129623cf7f77defde8895be7dce"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.135/tndl-0.1.135-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7e2de169b6f80c695e4e979b059935dc300c0820f4a94593202a89e3dbefab23"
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
