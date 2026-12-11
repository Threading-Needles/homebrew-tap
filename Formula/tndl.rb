class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.95"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.95/tndl-0.1.95-aarch64-apple-darwin.tar.gz"
      sha256 "b62e092000e864875e5e50abc837dd882ce7139564600dd7be3306f3d152406a"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.95/tndl-0.1.95-x86_64-apple-darwin.tar.gz"
      sha256 "ec016a6e2b92d8253f4110c82e6d0f00362898d454894bcda3d460b8fd25a99b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.95/tndl-0.1.95-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4720a1676636b3458b6c30ed07ecaff401e4c4bb7c642f1ded246a2d5fa6b57"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.95/tndl-0.1.95-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "eb5dda6da8e7ad2af13f7fc3a727eaafeef8b1a24fdf6f14b80c3df4d6871514"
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
