class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.87"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.87/tndl-0.1.87-aarch64-apple-darwin.tar.gz"
      sha256 "e734fd32a1cc004c483e5514f96b658ea0a8d6ba62f84e1a96eb71f1353a4c26"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.87/tndl-0.1.87-x86_64-apple-darwin.tar.gz"
      sha256 "ac86cf780e9cff49d04590f1720c33fb53813019a0f4e191e3efc23109f174a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.87/tndl-0.1.87-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "750ee7da3550e6415ac5ec9b302df574e0635809f81131a702b42fee47e986d8"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.87/tndl-0.1.87-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3ef6b4bc1ddb4086ac3c76c74268ee555502ec66c1d65c13c936f8055de5610"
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
