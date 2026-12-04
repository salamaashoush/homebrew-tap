class Moonproof < Formula
  desc "Native Rust developer framework, simulator, privacy auditor, profiler, LSP, and MCP server for Midnight"
  homepage "https://github.com/salamaashoush/moonproof"
  version "0.2.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.1/moonproof-aarch64-apple-darwin.tar.xz"
      sha256 "2dc9d31e7c2d9703d5596fb9b21504323dc4b82583996820187be66ba52ab614"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.1/moonproof-x86_64-apple-darwin.tar.xz"
      sha256 "7548ca5f2022a5384719041d4511cb7c9fbdf2935ea630ecd89bc5601440badf"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.1/moonproof-aarch64-unknown-linux-gnu.tar.xz"
      sha256 "95bdb9aacd07a6f9bf56d3a2acb3877c892629e2eed7e1f0120d0e6e4651996c"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.2.1/moonproof-x86_64-unknown-linux-gnu.tar.xz"
      sha256 "72acac986a6bb1fa6bde06d1d698c5e0161076787170fc536df34d3415fd29a2"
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
