class Moonproof < Formula
  desc "Native Rust developer framework, simulator, privacy auditor, profiler, LSP, and MCP server for Midnight"
  homepage "https://github.com/salamaashoush/moonproof"
  version "0.3.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.1/moonproof-aarch64-apple-darwin.tar.xz"
      sha256 "9c170b1f8b0384142fe2df3fbaa43436be498c091b6b330742dedfd13e5cafd1"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.1/moonproof-x86_64-apple-darwin.tar.xz"
      sha256 "d7295278f977dc7cbf64635868ce965ed1a02f22b23f13b275dbf822888f5871"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.1/moonproof-aarch64-unknown-linux-musl.tar.xz"
      sha256 "0fe1fa6ecc7c02a8c6be9a038e7e77d772daafce897c4193f3d1906f5ac2a320"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.1/moonproof-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2e62dff4cea75fb5568b59d6eac09749dac9efa07e2b84c2fa63e02628de4a27"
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
