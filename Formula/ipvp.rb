class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.1/ipvp-v0.9.1-darwin-arm64.tar.gz"
      sha256 "17a80b6b58dae221e024a245591f115e0bf9463edbd6155f15b11fb9176a89aa"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.1/ipvp-v0.9.1-darwin-amd64.tar.gz"
      sha256 "3e09ccbfebea4c761d17f91a159f874ecf9f7494d79add5c306a4f7cc0f034e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.1/ipvp-v0.9.1-linux-arm64.tar.gz"
      sha256 "0a14c77f6de66856adcfeee32304fbcd50f178442bb3a9d0cbf13b647c2db8f6"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.9.1/ipvp-v0.9.1-linux-amd64.tar.gz"
      sha256 "c776dbc8ef429bb53ff955c327be4e91065d32fc43977c022431bb3d9269c705"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
