class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.121"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.121/tndl-0.1.121-aarch64-apple-darwin.tar.gz"
      sha256 "381c1ca8865701a69727ff3f77311ccea707d5c56e22a2ab38f448d8caf57853"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.121/tndl-0.1.121-x86_64-apple-darwin.tar.gz"
      sha256 "046c3dade5db4149ab89e1ede4f01289b743e29b13aa9a041dcb32c049ba87de"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.121/tndl-0.1.121-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f721ff2957dfccfae4a97ddfc39ab7e09e40ee23a8f039715e63a992a92179f3"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.121/tndl-0.1.121-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c2d451a320c43a4a32fd13f46a6f983d45c98168e1f75c14add82f67b0062397"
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
