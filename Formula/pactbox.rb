class Pactbox < Formula
  desc "Independent Rust Pact 5 compiler, VM, formal verifier, ZK/Midnight toolchain, and Chainweb + EVM node stack"
  homepage "https://github.com/salamaashoush/pactbox"
  version "0.2.2"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.2/pactbox-aarch64-apple-darwin.tar.gz"
      sha256 "db73c0f26f0186a33ff9fbeddf8a39d115c332262a523778fc3c557d3d400226"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.2/pactbox-x86_64-apple-darwin.tar.gz"
      sha256 "b86425079540cde7e2df5e9d94b3ccc95316991ef316e47f97b617eb6ee34b3c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.2/pactbox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2e65116c744e09706605deb3f79056dd081ebf9b89daa7eac7dedd18273463b9"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.2/pactbox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9676159962c9545ae93e2c71fa6c2abdf1011f4ab6180f527eea54be2334d2c1"
    end
  end

  def install
    bin.install "bin/pact"
    bin.install "bin/pactup"
    bin.install "bin/chainweb-node"
    bin.install "bin/pactbox-chainweb-miner"
    bin.install "bin/pactbox-chainweb-indexer"
  end

  test do
    assert_match "pact", shell_output("#{bin}/pact --version")
    assert_match "pactup", shell_output("#{bin}/pactup --version")
  end
end
