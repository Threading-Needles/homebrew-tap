class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.118"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.118/tndl-0.1.118-aarch64-apple-darwin.tar.gz"
      sha256 "7d59a02c57c0b04ccd6189a4cd5f0db76ee5c1e7fa5a253518e813161b0b1800"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.118/tndl-0.1.118-x86_64-apple-darwin.tar.gz"
      sha256 "2cf11d931dd0805360254a29a929f970598d3d7dea7263a3197721e097119838"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.118/tndl-0.1.118-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "74321f5fe712f29e73fa719e962be01b85671172f835a7a1b637b407c111bb7b"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.118/tndl-0.1.118-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "72fe2834e997e54cbd7c846a8d369bf55fa4ebca584058279881db4cb837d953"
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
