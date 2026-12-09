class Pactbox < Formula
  desc "Independent Rust Pact 5 compiler, VM, formal verifier, ZK/Midnight toolchain, and Chainweb + EVM node stack"
  homepage "https://github.com/salamaashoush/pactbox"
  version "0.1.2"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.2/pactbox-aarch64-apple-darwin.tar.gz"
      sha256 "4af835effaa8a26bc5382a1f0c623fb108a8b8c1ecd828da27b036af8921dfc7"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.2/pactbox-x86_64-apple-darwin.tar.gz"
      sha256 "c9d91a2524ff915ceaacca3587d8e0064748a83b76917211e2fb6e1448d7a9bc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.2/pactbox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "107ad6283c73257bbe8391aeda0019f7e6e4bff915a47f496c698efbcdb6fb7b"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.2/pactbox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "99be79f7187ed6fd9228762508da08934d5d5b233c2b37b66d3c11d1a361c59e"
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
