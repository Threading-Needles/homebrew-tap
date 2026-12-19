class Tndl < Formula
  desc "Threading Needles platform CLI and MCP bridge"
  homepage "https://tndl.ai"
  version "0.1.111"
  license :cannot_represent

  on_macos do
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.111/tndl-0.1.111-aarch64-apple-darwin.tar.gz"
      sha256 "e867f8d4f92a143ea77c30a5a05f12b5eb2303da24bff0e5906340541c4d2e50"
    end
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.111/tndl-0.1.111-x86_64-apple-darwin.tar.gz"
      sha256 "e2cd339d4bb1775e1a18dfd1371806320b2457d0dff96db37ab60afc82eb8a36"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.111/tndl-0.1.111-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "30cc4af8404b0c660087cdedb6fa8bc76144fd2758ffca356742c31e1246ab46"
    end
    on_arm do
      url "https://github.com/Threading-Needles/homebrew-tap/releases/download/tndl-v0.1.111/tndl-0.1.111-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52569d915c4c17d1d0314163d11026685d55e1cdec59d7f5cd4d4dff03f8c454"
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
