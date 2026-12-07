class Latch < Formula
  desc "Use credentials. Never hold them. Zero-secret proxy, MCP gateway, and Remote Hub"
  homepage "https://github.com/machineyearningengineer/latch"
  version "0.1.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-apple-darwin.tar.gz"
      sha256 "971209e852b72877ff804af88dec50bff05e98669b76fe7684f347dc103c8276"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-apple-darwin.tar.gz"
      sha256 "482a45fb69ad04d036d1254fd5e229d48e784af685746e2a6700a881c149ce20"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b2cd29f5061540b5415bd51048d4e67c9ee978f8fe2b7fe1dbd4c79774a4958c"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5d2a01d571563e6270474a1a05ecf07c9f9c358430d948de2c5e54ef804562c7"
    end
  end

  def install
    bin.install "latch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/latch --version")
  end
end
