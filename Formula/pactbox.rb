class Pactbox < Formula
  desc "Independent Rust Pact 5 compiler, VM, formal verifier, ZK/Midnight toolchain, and Chainweb + EVM node stack"
  homepage "https://github.com/salamaashoush/pactbox"
  version "0.1.1"
  license "BSD-3-Clause"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.1/pactbox-aarch64-apple-darwin.tar.gz"
      sha256 "6fcb4781f59831b94cb4ce1de8cb4fd21f3d4d8aa7b5062fcb21c77c756b4a5a"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.1/pactbox-x86_64-apple-darwin.tar.gz"
      sha256 "798cec9957a92231b61a47ef53f5996ea0ee0eb490ed26f99fd2eec6bafbf844"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.1/pactbox-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d646b0f4321edfb706b760bee5dcf4a07c54f2b80718f9755e9e66f2281c37e7"
    else
      url "https://github.com/salamaashoush/pactbox/releases/download/v0.1.1/pactbox-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e88c67a5deb3ae3ae52be78b30b03b47e10fa24702d27a8da285c7daae754f28"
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
