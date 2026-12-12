class Pactbox < Formula
  desc "Independent Rust Pact 5 compiler, VM, formal verifier, ZK/Midnight toolchain, and Chainweb + EVM node stack"
  homepage "https://github.com/salamaashoush/pactbox"
  version "0.2.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.0/pactbox-aarch64-apple-darwin.tar.gz"
      sha256 "91ded78089b85571c29386e6e12e1ed317456ba75c02348440bef72b2a6a556d"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.0/pactbox-x86_64-apple-darwin.tar.gz"
      sha256 "d24131f04387f27f1b75f525ce70284f988a3095d62e8d55243430b1f75c0857"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.0/pactbox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9011ee1bec12c17b723a78575c217ce7cc0e9aaed6941e430468f776354a29c1"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.0/pactbox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4338128aa0140c8c4c47fbb7a9c65acee9499250c71504863f7c93822c640ac"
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
