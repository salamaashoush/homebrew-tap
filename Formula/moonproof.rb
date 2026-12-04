class Moonproof < Formula
  desc "Native Rust developer framework, simulator, privacy auditor, profiler, LSP, and MCP server for Midnight"
  homepage "https://github.com/salamaashoush/moonproof"
  version "0.2.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.2/moonproof-aarch64-apple-darwin.tar.xz"
      sha256 "ff0c068857e5d61b147a6c938d32b018e7d728eb45658f6803ff69cc870e5733"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.2/moonproof-x86_64-apple-darwin.tar.xz"
      sha256 "016d5bc9e20bf40ae972e97e85f97b23775ed5073067abc1448e3a3c7cad5b63"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.2/moonproof-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "a58e053ef9557af7a21c2e27d5db437bbff2559cb27422b03c7b7e453ae56991"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.2/moonproof-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "13fd04a6a36e866e0d3ea560335984ad81b8bed05542f24523db34156af92700"
    end
  end

  def install
    bin.install "bin/moonproof"
    bin.install "bin/moonproof-server"
    bin.install "bin/moonproof-wallet-server"
    (lib/"moonproof/node").install Dir["lib/moonproof/node/*"]
  end

  test do
    assert_match "moonproof", shell_output("#{bin}/moonproof version")
  end
end
