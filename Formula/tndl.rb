class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.73"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.73/tndl-0.1.73-aarch64-apple-darwin.tar.gz"
      sha256 "6145ef6b849586bc497d008f7d6efae0d94ed004278ff70d8ff5d70626c29226"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.73/tndl-0.1.73-x86_64-apple-darwin.tar.gz"
      sha256 "5d1da5f26e4260d1b262c9ce8e0f754b67aa9c5b4a1a0bf99dbb9cbad2d0c598"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.73/tndl-0.1.73-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "44f77cc43002b28c7e17e04b4177fcd45792c200c9998da6c09f2fd5047f6aa2"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.73/tndl-0.1.73-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "38d7c7f6eead47409b9b419ef35fc4bd589cd548c25145dc45c2e9aff76da334"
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
