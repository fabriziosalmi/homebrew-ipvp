class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.2/ipvp-v0.7.2-darwin-arm64.tar.gz"
      sha256 "3324bb775fc4ef8bfc5dc74e697d3d143986f8ff14c207254b2d671accce4f07"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.2/ipvp-v0.7.2-darwin-amd64.tar.gz"
      sha256 "aa77e53a399aca53338e0b4570da0a5a4a6a954c785c79a35183a2c20d47e137"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.2/ipvp-v0.7.2-linux-arm64.tar.gz"
      sha256 "8e0222fe1bab79469c0e5cf384da77057818dc441b6c30734ae35b5dabc1877f"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.2/ipvp-v0.7.2-linux-amd64.tar.gz"
      sha256 "ecc5d05cf614e05e10487a1bff58a3050fb41c8b55a38ccae9b337e4bcfd95bf"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
