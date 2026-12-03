class Sweeprs < Formula
  desc "Fast disk cleanup TUI written in Rust"
  homepage "https://github.com/salamaashoush/sweeprs"
  version "0.9.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/sweeprs/releases/download/v0.9.0/sweeprs-v0.9.0-aarch64-apple-darwin.tar.gz"
      sha256 "9bdbbdd30225c14cd4304de18664f41de71c48f61f4066b1c060bd75ac5d6d91"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/salamaashoush/sweeprs/releases/download/v0.9.0/sweeprs-v0.9.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30c0d83b759972b358f8ba490e1b0071e5c579f2ae673104a8c3e8a1fb90514c"
    else
      url "https://github.com/salamaashoush/sweeprs/releases/download/v0.9.0/sweeprs-v0.9.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "de99df29e4ec9129188fae8ffb4b9ba4724a0b9302d15551b56e187524f2c753"
    end
  end

  def install
    bin.install "sweeprs"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sweeprs --version")
  end
end
