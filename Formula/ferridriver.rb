class Ferridriver < Formula
  desc "Rust-native browser automation, test runner, BDD runner, and MCP server"
  homepage "https://salamaashoush.github.io/ferridriver/"
  version "0.9.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.9.0/ferridriver-0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "bf7e49c2b371d366541718a25cfa49ddb4b60aa9f9eafbb1634bf94e8f19096c"
    else
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.9.0/ferridriver-0.9.0-x86_64-apple-darwin.tar.gz"
      sha256 "7c38a93b3ce63a4ed91735268a55f4f295efcaf0810b7dd145e4ef311c6b3d73"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.9.0/ferridriver-0.9.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9ca105b95704c6812c050766c0ff35cb741c4920044acf0e3bed061515176cf2"
    else
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.9.0/ferridriver-0.9.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "290f3bfe006eb249ce2725c24c38796eca48cb52d2cdb487b0ed090f19911776"
    end
  end

  def install
    bin.install "ferridriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferridriver --version")
  end
end
