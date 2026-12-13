class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.97"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.97/tndl-0.1.97-aarch64-apple-darwin.tar.gz"
      sha256 "23c9904333750866998df3bd22178141444b45023d92250c39c07b54248fba96"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.97/tndl-0.1.97-x86_64-apple-darwin.tar.gz"
      sha256 "e2b15b72948bbaabaa606d53a7188ca80e6f544fbb948ccbada0e3eefa886b18"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.97/tndl-0.1.97-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a568138ec4487f2dd7514f1e7107daa22b4f9094508ebe26fdd262670bc14584"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.97/tndl-0.1.97-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18960210467fbeace6bec47d3870dcd837e354f3048188d491f8c6876d524765"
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
