class Pactbox < Formula
  desc "Independent Rust Pact 5 compiler, VM, formal verifier, ZK/Midnight toolchain, and Chainweb + EVM node stack"
  homepage "https://github.com/salamaashoush/pactbox"
  version "0.1.0"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.0/pactbox-aarch64-apple-darwin.tar.gz"
      sha256 "62290fdc400bfdf629da5a806c8498538d4fc6775ee2447591b5f5258d6b4196"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.0/pactbox-x86_64-apple-darwin.tar.gz"
      sha256 "e3ca1eec2f2bf29e2d951a7439f61db37e77a75d80634288533059190108330f"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.0/pactbox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2adef35bf37a7a35db5e6f6cf0f34215fbc030a830ce7774fbedf7a777f325a3"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.0/pactbox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "95277e5c4bc23b6638f487564ace052aaba2cf3f6c83ce06f60a7d03ad99c982"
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
