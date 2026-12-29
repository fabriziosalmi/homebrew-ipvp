class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.15.0/ipvp-v0.15.0-darwin-arm64.tar.gz"
      sha256 "11ddee2beb5112b5de1b4925e63aa678fc3bb8d433f6e247ccc92220684b149d"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.15.0/ipvp-v0.15.0-darwin-amd64.tar.gz"
      sha256 "e41743c90ecc8ffefa68daa23eff3d66ce0a30497715b37a3c19179aaea0e53c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.15.0/ipvp-v0.15.0-linux-arm64.tar.gz"
      sha256 "49249d5edb08ed9a70c05d41e546f637620519877d92dfe4ae508c88f5cc54eb"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.15.0/ipvp-v0.15.0-linux-amd64.tar.gz"
      sha256 "e9c24b069c06dd90a10e148b127dd2b76a520a94f440163303643d190f580443"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
