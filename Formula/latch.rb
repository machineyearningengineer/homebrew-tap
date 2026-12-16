class Latch < Formula
  desc "Use credentials. Never hold them. Zero-secret proxy, MCP gateway, and Remote Hub"
  homepage "https://github.com/machineyearningengineer/latch"
  version "0.2.0"
  license "AGPL-3.0-only"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-apple-darwin.tar.gz"
      sha256 "41592a69c34d837320c539346214db9581674c7f131b94fea9ff8a62a832a108"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-apple-darwin.tar.gz"
      sha256 "340108b43e43b8e1aa14f8dab1b5ecf8a8e453bb81a0fa73c9cfc712b11bc08a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "20b76a30210f2de992de730cba1e3c2439555ef77fe1e9f08b9aa99f04a50ece"
    else
      url "https://github.com/machineyearningengineer/latch/releases/download/v#{version}/latch-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "04d710d855fb1997e85d76d315d7963a1b348e27081d3a44946387ac19236992"
    end
  end

  def install
    bin.install "latch"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/latch --version")
  end
end
