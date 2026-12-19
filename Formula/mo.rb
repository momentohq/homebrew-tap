class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.279.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0db4fcb1ed64155e648b5dfd04103f5cb38da8622aede3b21bab348854493fbb"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "5573ea08615165cd77fa5e39a7a25f8a6ee47e7e5d0bd2c3449bdb1b9bc3a2f5"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.279.0/mo-0.279.0-x86_64-apple-darwin.tar.gz"
      sha256 "a8bad96e1fdf9ed4432d256d1b17c116b40aa4a3743fe3bc7915864f2d3fc3f8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.279.0/mo-0.279.0-aarch64-apple-darwin.tar.gz"
      sha256 "6fb6bb63d5143eb3fb9de3000693c6599a59ca6c49ce9b144c96ab7ae80e028b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.279.0/mo-0.279.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7d51e05610aa05344b4a1befb0d988f8c368380aee53a2261e68d13539122240"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.279.0/mo-0.279.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d8be60f73df61e38350cbfdcbd65169758c910cff27fa22fbc4fed64bb4af702"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
