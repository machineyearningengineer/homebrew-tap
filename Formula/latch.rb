class Latch < Formula
  desc "Use credentials. Never hold them. Zero-secret proxy, MCP gateway, and Remote Hub"
  homepage "https://github.com/machineyearningengineer/latch"
  version "0.1.3"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-apple-darwin.tar.gz"
      sha256 "46bf3bc206103ca6cd5554740f471e297971652ade0c9722f55bc8ed8e5be826"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-apple-darwin.tar.gz"
      sha256 "84e4be4af4894daf59ba02e6a6f2765913c6f9b2bcad112a70a49d0390d89f5b"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b3d42b3024c0f2f9a0d6ecf0d02ba6f7f05ad3682753e4b3d78facc9464f6e54"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b468c2db4ffd182c970482e3088ec7d1175ab1d88e913a50bfee20ffd78316ba"
    end
  end

  def install
    bin.install "latch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/latch --version")
  end
end
