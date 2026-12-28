class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.13.0/ipvp-v0.13.0-darwin-arm64.tar.gz"
      sha256 "4c6d26247c1de563c14bacb8c976eaa9f57ffc46310455b9d8a10b8103aa4407"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.13.0/ipvp-v0.13.0-darwin-amd64.tar.gz"
      sha256 "667cf692cb4ca4f991ef081cde3bf295b8a45b9aa1ca8bf0c7e68466957956a3"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.13.0/ipvp-v0.13.0-linux-arm64.tar.gz"
      sha256 "991d537bc26a935e2c614fa24b19736373202e99a70a28b6712ccb1403ba7e86"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.13.0/ipvp-v0.13.0-linux-amd64.tar.gz"
      sha256 "0b2457f441fe1af4be708fd47b3ed31ae63c5214dd9db19b3fd14e2ddec685e1"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
