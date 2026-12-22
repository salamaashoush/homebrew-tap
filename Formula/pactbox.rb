class Pactbox < Formula
  desc "Independent Rust Pact 5 compiler, VM, formal verifier, ZK/Midnight toolchain, and Chainweb + EVM node stack"
  homepage "https://github.com/salamaashoush/pactbox"
  version "0.2.1"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.1/pactbox-aarch64-apple-darwin.tar.gz"
      sha256 ""
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.1/pactbox-x86_64-apple-darwin.tar.gz"
      sha256 "69c0fe9fea3010dcfe3b989db2cb012aa8335ff999203fe5cf0c531e2ee016c5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.1/pactbox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "174c714207072eebc42db6151346d2014e3650d654d277b2939a48a54e7892af"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.2.1/pactbox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "35dc96df7ffe649cdee979c428f664397a282ee0ee893f2957951755b6391fdd"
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
