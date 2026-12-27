class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/salamaashoush/ferrimock"
  version "0.14.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.14.0/ferrimock-0.14.0-aarch64-apple-darwin.tar.gz"
      sha256 "a55ba6651d8391986117afcc1223abd0bda2227ed2a46ce53929a88be8b82c55"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.14.0/ferrimock-0.14.0-x86_64-apple-darwin.tar.gz"
      sha256 "fab402095bf50aa40ede2d894fd8be56b248120cc19cf7dba8486c8a41913a28"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.14.0/ferrimock-0.14.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3756b893a7664ec81b01ee00c9280d25d2f71e853ab1e6076d384b3068d55a77"
    else
      url "https://github.com/salamaashoush/ferrimock/releases/download/v0.14.0/ferrimock-0.14.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7c54a3ec0f5604dd889bac709c2be2fc3a153bae5c3e6921ec79f08347094204"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
