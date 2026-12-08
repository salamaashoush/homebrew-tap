class Moonproof < Formula
  desc "Native Rust developer framework, simulator, privacy auditor, profiler, LSP, and MCP server for Midnight"
  homepage "https://github.com/salamaashoush/moonproof"
  version "0.3.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.0/moonproof-aarch64-apple-darwin.tar.xz"
      sha256 "ae45dee5a264bf738ba536a4db4c0e4e010e2b17168a1da7ce791597158b5abc"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.0/moonproof-x86_64-apple-darwin.tar.xz"
      sha256 "ddca0401b6c96aea0b5a05b0af1c3ef39718e188f0f346d4ac0edfbd681e114c"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.0/moonproof-aarch64-unknown-linux-musl.tar.xz"
      sha256 "2d72c96f616eb6893712aaa4271ef29a7c91ea1267b6e9bc8f042995e62bd6ff"
    else
      url "https://github.com/salamaashoush/moonproof/releases/download/v0.3.0/moonproof-x86_64-unknown-linux-musl.tar.xz"
      sha256 "2805e4bfcf2799539fd2000f928ced882fae31e49d4324883b6c4a4b746f2fb1"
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
