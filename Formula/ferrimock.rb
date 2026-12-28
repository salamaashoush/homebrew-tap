class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/salamaashoush/ferrimock"
  version "0.15.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.1/ferrimock-0.15.1-aarch64-apple-darwin.tar.gz"
      sha256 "fb1f0c2d6ec552dc81c3b02d31075feb13a8bb6f507e98ee4d38d90b92922125"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.1/ferrimock-0.15.1-x86_64-apple-darwin.tar.gz"
      sha256 "8affd382f5d85d9816b7e529fee72d3b606b3dde354eb67dbb2da2a77287d481"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.1/ferrimock-0.15.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "67be287bbf0d87231c8d49917d0a36eee9a6aef3321690c547bcd74219ff8a1d"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.1/ferrimock-0.15.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29e1959df59ee397191c9848fef5a0fff47949ecfaa6fe08745f0db8223d8459"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
