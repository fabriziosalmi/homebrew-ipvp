class Ipvp < Formula
  desc "Decentralized dual-stack naming with Ed25519-pinned TLS 1.3 and QUIC"
  homepage "https://github.com/fabriziosalmi/ipvp"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.0/ipvp-v0.12.0-darwin-arm64.tar.gz"
      sha256 "3a120fd6956a2822b2fd0460f96ef3a8e7ccaa651577af38646175dcacfdef2f"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.0/ipvp-v0.12.0-darwin-amd64.tar.gz"
      sha256 "e3263df070576811d4eb880b7d3e5473f312a9a398ad5b8f59091ce64373d6ea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.0/ipvp-v0.12.0-linux-arm64.tar.gz"
      sha256 "df7e67065aec2e816f2998de8df887d104ba0d48b13f59e3090ca55bb8847faa"
    else
      url "https://github.com/fabriziosalmi/ipvp/releases/download/v0.12.0/ipvp-v0.12.0-linux-amd64.tar.gz"
      sha256 "d6839ff93b3886b1c588d7b193055c2e10bde1f6a6ed1ff945163a3b4c6e6796"
    end
  end

  def install
    bin.install "ipvp"
  end

  test do
    assert_match "ipvp #{version}", shell_output("#{bin}/ipvp version")
  end
end
