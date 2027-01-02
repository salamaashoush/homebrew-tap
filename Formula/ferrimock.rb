class Ferrimock < Formula
  desc "High-performance HTTP & GraphQL mocking server and framework in Rust"
  homepage "https://github.com/ferri-land/ferrimock"
  version "0.16.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.2/ferrimock-0.16.2-aarch64-apple-darwin.tar.gz"
      sha256 "d63a77483439ba17a914d524c74c401e838ce2998e7dffe6a9359df6aa9a8e8e"
    else
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.2/ferrimock-0.16.2-x86_64-apple-darwin.tar.gz"
      sha256 "0c64fa0bdcde0604ceeee584755ade258b22d8409429e4592436efa98ff2e3e9"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.2/ferrimock-0.16.2-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21dbc71fa7067028d6dcb455ac9490e4bc05dedd89d2823afe2a049a3bc85ffb"
    else
      url "https://github.com/ferri-land/ferrimock/releases/download/v0.16.2/ferrimock-0.16.2-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1191c4a7970fd9f12678bec972fdfb43d117106a2997655e1b2bb865c4803226"
    end
  end

  def install
    bin.install "ferrimock"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ferrimock --version")
  end
end
