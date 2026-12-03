class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/salamaashoush/ferrimock"
  version "0.11.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.11.0/ferrimock-0.11.0-aarch64-apple-darwin.tar.gz"
      sha256 "da1b780e9cb877648b325ec057dd4e48e4fc9e751084c6a3910608d5bea758e9"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.11.0/ferrimock-0.11.0-x86_64-apple-darwin.tar.gz"
      sha256 "b22d9ac2e23c63abb5dd85b646b34401065840f86578a540ec08aa1ef79721d9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.11.0/ferrimock-0.11.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91d4f450b5c08edb1686d6e5f51d6eae29d2a254dcb780a07f2af77d5928ff11"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.11.0/ferrimock-0.11.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "30c0eecf7bec86b15bb52b72f44eed355b8b4826e6f37796a1fca536292fa5f6"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
