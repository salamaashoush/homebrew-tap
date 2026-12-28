class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/salamaashoush/ferrimock"
  version "0.15.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.0/ferrimock-0.15.0-aarch64-apple-darwin.tar.gz"
      sha256 "b96111502a574d240fb2a020e88ce520bafbdbdd2194218f9a51e56af941cfe7"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.0/ferrimock-0.15.0-x86_64-apple-darwin.tar.gz"
      sha256 "7b65f84d6dae0060c95af30915d3dbff40c6327a27474419ed849bffcb24b8b0"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.0/ferrimock-0.15.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "264778182eb9097cbfeb665a188d100000b01d347a83f97a77845aea0347c52c"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.15.0/ferrimock-0.15.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7ccf5f1d8f49965bef73cc10dff0a664365d5d7b841fc359c25393960131c4da"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
