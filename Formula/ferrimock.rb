class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/salamaashoush/ferrimock"
  version "0.12.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.12.0/ferrimock-0.12.0-aarch64-apple-darwin.tar.gz"
      sha256 "704abf306e341bebdb791cf9d639e99e30ef5857ba3a62c4c6c4650d038b8e7f"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.12.0/ferrimock-0.12.0-x86_64-apple-darwin.tar.gz"
      sha256 "d7b7e1d8cfb4fa1fb62f70b1117a62c1b140010fb71f9e582fbfb6ef5d8fcdd1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.12.0/ferrimock-0.12.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "60de037093cd0ea9eea14a89d58b2822d19d7811f0753a3d93cccf9b9d51959f"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.12.0/ferrimock-0.12.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "27288a6e5d1492d7bdbbb06535187c701fd093382410c33f29ee8625395cec87"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
