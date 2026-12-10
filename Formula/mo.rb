class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.256.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "3946e1631365ea16fe5f63ea1a4c1d3576614f5e8d35181c90bbe40b37acd925"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2dbabfbcc764096843e3ecafaa04151dfb2bb3711ae266add7a59c4eaf865faf"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.256.0/mo-0.256.0-x86_64-apple-darwin.tar.gz"
      sha256 "c04f410fffdc3b202183a8417f4499dd976f311e3939bd66fdf8bf6e0c4d9771"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.256.0/mo-0.256.0-aarch64-apple-darwin.tar.gz"
      sha256 "fa1de76d3374714cb5a958cb4701d3dfcb601b2dd05a629a3671cc6b62cdb3dc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.256.0/mo-0.256.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e8156be72e91ebe542e03927ff728e9d585c3ab4537fe5699def2323ec7b90bf"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.256.0/mo-0.256.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ea05b19d4cf04abaa740245d79edbe1f55830fad50cbab3f36240d3520425911"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
