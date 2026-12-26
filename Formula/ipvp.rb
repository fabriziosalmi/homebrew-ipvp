class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.10.0/ipvp-v0.10.0-darwin-arm64.tar.gz"
      sha256 "8c238246c93d2c41d37bd1114817e1a224a52dcd9e6103c6cdb60fde66896e66"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.10.0/ipvp-v0.10.0-darwin-amd64.tar.gz"
      sha256 "46acfb7f0da8fa40b4644aa0af00529903ad6971eadd77286f3c6d337e4881a1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.10.0/ipvp-v0.10.0-linux-arm64.tar.gz"
      sha256 "cd01f119041784bcb3176a9dd524eaad7ccc57729a72b18c046f04e7b74c7f88"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.10.0/ipvp-v0.10.0-linux-amd64.tar.gz"
      sha256 "9bb070a8da48161fc7516e2dff60254294fb7783241bd7b4f8918a729e561494"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
