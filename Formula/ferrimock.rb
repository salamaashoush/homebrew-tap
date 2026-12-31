class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/ferri-land/ferrimock"
  version "0.16.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.1/ferrimock-0.16.1-aarch64-apple-darwin.tar.gz"
      sha256 "ae40c008349e0ab174e5b285faf91a75e4331b0cdd043540706501646f1e842e"
    else
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.1/ferrimock-0.16.1-x86_64-apple-darwin.tar.gz"
      sha256 "07748270c6b49f3aec0fb13c7a9d0bda4431b1bbf978942420b26c01e6cadbea"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.1/ferrimock-0.16.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e170527d588f7029d8f9bcd2914b341eab4a386c74dd0031e3e655a4365945d1"
    else
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.1/ferrimock-0.16.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df3bd7bdfd10cc4339014246b4e15081efee59598c9f2d77cba115af1213f586"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
