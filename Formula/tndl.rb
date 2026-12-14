class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.98"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.98/tndl-0.1.98-aarch64-apple-darwin.tar.gz"
      sha256 "05443fb13ec726fec7e3e5a53a29f038e8083c87865baaaa54822beb7c2bf65d"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.98/tndl-0.1.98-x86_64-apple-darwin.tar.gz"
      sha256 "545d1f0507f97dfc5feebb6ada7940269336b32b0cf2229fdcba266c3b711a9e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.98/tndl-0.1.98-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "902cd14df49c2cb8df3217e44aeb1c41c63dc37207e2b532f9dc1210f09dead7"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.98/tndl-0.1.98-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "23ea959b62006d5b88f3c62d066acd75f5ae564b996637796240c1dfb2bd869d"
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
