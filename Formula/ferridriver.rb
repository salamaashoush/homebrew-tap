class Ferridriver < Formula
  desc "Rust-native browser automation, test runner, BDD runner, and MCP server"
  homepage "https://salamaashoush.github.io/ferridriver/"
  version "0.8.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.8.1/ferridriver-0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "a457967e990665dfe60afa6defb7853054c933c733bfe00c90d9da0150d61daa"
    else
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.8.1/ferridriver-0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "7d17811d516d4ee193bc9904a374a67966ca51814e548ed93a0308e35587b6d1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.8.1/ferridriver-0.8.1-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8dc101b1163e546bd9a952bb28cd7441f8a15d0e51e34c390ffffab9b6d30e33"
    else
      url "https://github.com/salamaashoush/ferridriver/releases/download/v0.8.1/ferridriver-0.8.1-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0b3bee7dc177612b23773a37b09efd3588292f3ac3bf474b74c64c3475056fa8"
    end
  end

  def install
    bin.install "ferridriver"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferridriver --version")
  end
end
