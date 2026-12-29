class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.14.0/ipvp-v0.14.0-darwin-arm64.tar.gz"
      sha256 "6cbe94bdad781d792605125d2d0b06c322f04b1c1cf34b46cd49398f55d5107d"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.14.0/ipvp-v0.14.0-darwin-amd64.tar.gz"
      sha256 "b7f28a55349700faa37a371ac3be94cf24770687ec60203590fbb8fabc593faa"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.14.0/ipvp-v0.14.0-linux-arm64.tar.gz"
      sha256 "446914fb069728315c71dfa4ff46d640107ecf9a3ec06af305631bde337225fe"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.14.0/ipvp-v0.14.0-linux-amd64.tar.gz"
      sha256 "5313a25e7d1f62d07c2aeef7b827ae140268741798e067f8c34a2fcb57035bbe"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
