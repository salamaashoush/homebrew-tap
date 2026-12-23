class Sweeprs < Formula
  desc "Fast disk cleanup TUI written in Rust"
  homepage "https://github.com/salamaashoush/sweeprs"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/sweeprs/releases/download/v0.10.0/sweeprs-v0.10.0-aarch64-apple-darwin.tar.gz"
      sha256 "ed19a00792b4282a6f6e265a9135e44203cc14af0b45a3b4b2f77fa188da18ee"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/sweeprs/releases/download/v0.10.0/sweeprs-v0.10.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7265e7f8a8ac9debfa1d3deea0a1a56f8aa14e43b8e775dd7931821f2c014b98"
    else
      url "https://github.com/salamaashoush/sweeprs/releases/download/v0.10.0/sweeprs-v0.10.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88f66e7ad65965302adcb4021a82ddcd43b440f7cfcf4a126ff934366113b287"
    end
  end

  def install
    bin.install "sweeprs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sweeprs --version")
  end
end
