class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.274.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1fe6ad5d6154dfcda95e4917ee558cff08e5857af3862df3c70a0d2c0b92ef25"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "19b2063e3a9cfb5509bb2873cc79ef94f427f9187507f0c555e576e27b5866eb"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.274.0/mo-0.274.0-x86_64-apple-darwin.tar.gz"
      sha256 "1e2decb599f351c2f4ef5aad76d4c0466b253b73160dfc8098cf313d5926774a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.274.0/mo-0.274.0-aarch64-apple-darwin.tar.gz"
      sha256 "89818b8c744ed9ec1419169e75a97e732af176cfc5e30bdc0fdcbc01d2790d17"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.274.0/mo-0.274.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b5b8bd35e3fd211446a2eb9d3331cb0b03f5e36b910b6b26fa2de89073f48d4c"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.274.0/mo-0.274.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c58fcdbdd4ede4c4b3ef9349d00bc4b25ee1c6f83f9d2974bf07a8be693884b8"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
