class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.0/ipvp-v0.9.0-darwin-arm64.tar.gz"
      sha256 "f67c274aa4b5b27ed52a31796873154d8f7b33b9793010cf3d37d1b425521a13"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.0/ipvp-v0.9.0-darwin-amd64.tar.gz"
      sha256 "05dda251a853542f81c87ff14ff6736a1ba34b5fcf051adeba785930b2fc0567"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.0/ipvp-v0.9.0-linux-arm64.tar.gz"
      sha256 "24ebc5d8d10acd0683ca3caf8a9beffe5732b5891b74087dc993acf9d8534f9e"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.0/ipvp-v0.9.0-linux-amd64.tar.gz"
      sha256 "09fca5926ad6aea1c31088cb225c5bd66df809a315e62ae1cf40aa49940f075b"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
