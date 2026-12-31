class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/ferri-land/ferrimock"
  version "0.16.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.0/ferrimock-0.16.0-aarch64-apple-darwin.tar.gz"
      sha256 "7d1d3be02dcfe982e2a77c3afe6e1eaac37f6dbf8f0ea0ed480087c9782a7827"
    else
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.0/ferrimock-0.16.0-x86_64-apple-darwin.tar.gz"
      sha256 "4d658ef4efd25469e8733b812320db113fb70304d366f0cda026d187aafb90d5"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.0/ferrimock-0.16.0-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5dc97a3d56d9eb343f3fd76399f5d6b2f88ee41f204c58a867eedc772904b56a"
    else
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.0/ferrimock-0.16.0-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8d78f768bdcc5c48cc86e5f13022d2e1e01d90cef41c0deb775eb154f603c303"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
