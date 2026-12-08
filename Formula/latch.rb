class Latch < Formula
  desc "Use credentials. Never hold them. Zero-secret proxy, MCP gateway, and Remote Hub"
  homepage "https://github.com/machineyearningengineer/latch"
  version "0.1.5"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-apple-darwin.tar.gz"
      sha256 "2b163c78bd4126c3feb255b67547b1381e18c83bb388ae2ee4fdb3653b385b04"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-apple-darwin.tar.gz"
      sha256 "8e21c4ade442829bfd2bd3269d1992a97325e39982918739bba36edf586d7e69"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c8abf8d38e3739050493b53762c5c249eac8bbcc3e94d3d64cff702ccbb13830"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ca18c1f4e5f0ed422d804a56b4847c8e551e4371330c4ab4b86ea7f3773ad1fa"
    end
  end

  def install
    bin.install "latch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/latch --version")
  end
end
