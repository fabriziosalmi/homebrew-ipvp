class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.0/ipvp-v0.8.0-darwin-arm64.tar.gz"
      sha256 "d94de2bb8689b6b1d7c208a90f8055d5904905b400ab36044c6907f10b12938a"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.0/ipvp-v0.8.0-darwin-amd64.tar.gz"
      sha256 "bbbdb8e9abade40e0c489764be0334f6c4556d9af0c5ed0ff6ba58001f06f408"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.0/ipvp-v0.8.0-linux-arm64.tar.gz"
      sha256 "7678e51e390a78fdbe3f5cfd599fc2598962681f251343752ce83ff90bf1dc9a"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.8.0/ipvp-v0.8.0-linux-amd64.tar.gz"
      sha256 "c942e64f5709b2c13a9eb14835544de1d44494700dfa741050a758cd1f302f91"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
