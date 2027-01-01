class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.143"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.143/tndl-0.1.143-aarch64-apple-darwin.tar.gz"
      sha256 "4dc494abeeddf69074fdbed3eb34f19e92ebc9a1597918041c672971db6aa4eb"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.143/tndl-0.1.143-x86_64-apple-darwin.tar.gz"
      sha256 "9da5218e45742bd8694546cbda4c98014f9a3ba679daf5e973d9ddd83c4b4485"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.143/tndl-0.1.143-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8ba438b54e686b91b938c0148f3ef84f7a4c3c1172974ae4262da169a38e8cef"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.143/tndl-0.1.143-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a14ad8cf4b6a61c0f97114d70cdd502a2fbcb880bb0d3db85de41583be70a491"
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
