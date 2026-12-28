class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.1/ipvp-v0.12.1-darwin-arm64.tar.gz"
      sha256 "2c5a416c79b0d790d807e9bddacfdc2d5a1ebf5b6ce488cc02c93879343f9033"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.1/ipvp-v0.12.1-darwin-amd64.tar.gz"
      sha256 "b0d9a21af35688d85752bd5242f0964bef959c06b9908419f01e56bde8e22d6c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.1/ipvp-v0.12.1-linux-arm64.tar.gz"
      sha256 "ea1e5a822c5df523dd36b97b4c25982de6394ae5d0017caec5c99fb11a278bed"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.1/ipvp-v0.12.1-linux-amd64.tar.gz"
      sha256 "ed1cd211f7fc12c40e1b5fb0290ce41690a1e915feef18992bc6501824fe0daa"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
