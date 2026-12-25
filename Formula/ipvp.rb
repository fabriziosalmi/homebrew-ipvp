class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.1/ipvp-v0.8.1-darwin-arm64.tar.gz"
      sha256 "3780d487b203cc22be94efa37fe89a0b761bb180872138f5ae39bf50a8b577a5"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.1/ipvp-v0.8.1-darwin-amd64.tar.gz"
      sha256 "e07b1b449fc71914ec18aab57eac2e51e1757706bbc706b758792bb5056015a6"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.1/ipvp-v0.8.1-linux-arm64.tar.gz"
      sha256 "8e04fe973edcc9a21d85ad3c96ea54113b293bdc1138b8d4982ba562196e1dc8"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.1/ipvp-v0.8.1-linux-amd64.tar.gz"
      sha256 "0312c148591721790350a781c84c7178feda7fb07b4c4e27376167c6eacfdfc8"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
