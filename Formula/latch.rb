class Latch < Formula
  desc "Use credentials. Never hold them. Zero-secret proxy, MCP gateway, and Remote Hub"
  homepage "https://github.com/machineyearningengineer/latch"
  version "0.1.7"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-apple-darwin.tar.gz"
      sha256 "c6e112a1292e358858dfe856e2e3d67587f1e77dce1cd0c30134f84e497e1730"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-apple-darwin.tar.gz"
      sha256 "7e26e5a518316ec517af172fbf77cb30f09ac71187c08dfc6ccc8b80f28d2748"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "371f3ce59d813a81fd5b98bc1a3d9545d70432d227715f3e04a055d1bf399fb9"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9043a3514e320356870abc2faf5e3221920455de871b1daa0cdb2501da24b272"
    end
  end

  def install
    bin.install "latch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/latch --version")
  end
end
