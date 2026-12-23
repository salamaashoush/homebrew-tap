class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/salamaashoush/ferrimock"
  version "0.13.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.13.0/ferrimock-0.13.0-aarch64-apple-darwin.tar.gz"
      sha256 "e7f189fc9621346b6003c93dc96539f21383e5179669db707e7a721ecb988d4d"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.13.0/ferrimock-0.13.0-x86_64-apple-darwin.tar.gz"
      sha256 "e5ee845441e5311d6e587f2fa8a25ea9928d5e55e171ff6de62478baba3d42cc"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.13.0/ferrimock-0.13.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7eaa4c45c9e70e4b1b72309be8d16ab9f0dd320d785d01280e5d0661b0def9b4"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.13.0/ferrimock-0.13.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2481530b90bef3b7c81b5158e3685f8f71485bf55d8c7fd815c084b1bf1ea409"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
