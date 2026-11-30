class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.75"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.75/tndl-0.1.75-aarch64-apple-darwin.tar.gz"
      sha256 "c3067ba54db8328acab5612c79f32d7b119ca95ab21ac6eec2a4c42e082d98c7"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.75/tndl-0.1.75-x86_64-apple-darwin.tar.gz"
      sha256 "505359dd9674fedc2e92e988971172cb5e7a61a6ac338711d66f210e5a6453a1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.75/tndl-0.1.75-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d2d11a5a037e3fd2bea99b5a12e82b9616e56d8045bf0293f364fceca7617f2c"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.75/tndl-0.1.75-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2877c3ac7cf18f4b59f5b257937f7bd6a2889b74fdc0bf17988c7bdea4ffa43a"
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
