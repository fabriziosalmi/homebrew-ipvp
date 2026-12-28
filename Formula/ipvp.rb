class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.11.0/ipvp-v0.11.0-darwin-arm64.tar.gz"
      sha256 "f493b8da09703e5e3de6ea0a9336c43a0dfad6e5adbbb2078b66d21e876ab0cd"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.11.0/ipvp-v0.11.0-darwin-amd64.tar.gz"
      sha256 "ff5b9fd7dfa93d5ba7e608ccce98307eb354e290ecb0ab7783a32cee142e2965"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.11.0/ipvp-v0.11.0-linux-arm64.tar.gz"
      sha256 "af5883290d64fed8512641acffc4f1f4fe58cb5b0f1baa599554f7859bf65d4c"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.11.0/ipvp-v0.11.0-linux-amd64.tar.gz"
      sha256 "28e14a82183245341fddee0235a18b3b971ca70384476ad28510116d7af9a8f2"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
