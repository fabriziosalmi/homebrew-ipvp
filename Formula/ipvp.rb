class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.1/ipvp-v0.7.1-darwin-arm64.tar.gz"
      sha256 "6a1ab35676f5a3d43810b4b9407e1829c3246c2352f77672c4f8af2c87cbda5b"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.1/ipvp-v0.7.1-darwin-amd64.tar.gz"
      sha256 "c89c5e52f6cb798d7e2b22569a8f73a103cc0661d46ec4ebb52f8d98b2755f03"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.1/ipvp-v0.7.1-linux-arm64.tar.gz"
      sha256 "8fc1c1125cfeddae1a6e4d2620a9ea3bcd42b5316e027e2ebc452f6aadf1682c"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.7.1/ipvp-v0.7.1-linux-amd64.tar.gz"
      sha256 "d21ab302b213e4dd281ab45ad38eae46816d28766357c9df3565000fdb89fdcb"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
