class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.77"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.77/tndl-0.1.77-aarch64-apple-darwin.tar.gz"
      sha256 "679f3407e7ed1ddd91fc38347b8e1ebfaf8a9928d999d3a256155ecaad25f3fd"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.77/tndl-0.1.77-x86_64-apple-darwin.tar.gz"
      sha256 "2330a1ac822c8b8237e17ffd262a2fd4e4c09140a526678c7ac3ef4d585bfe42"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.77/tndl-0.1.77-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "83e4880ed524dcc500fa05a16037148cbe67db1811a1e3281aadae9bcc7ef4e3"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.77/tndl-0.1.77-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ee885e4c824e2b1fa4c2e80f961c7db20539e0b41e975fad3f882ab0a1257cf3"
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
