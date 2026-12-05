class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.239.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1ccdec22132e0246e7ebf26be9c53e70ee4cf4964a1ccc756fdc046cc048027f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a2e233f91cc7688c1d7cdf2fb18a91fbf1464311f5c781deed1415f186be69af"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.239.0/mo-0.239.0-x86_64-apple-darwin.tar.gz"
      sha256 "3177942a25ba3eb0aa7d27842397329306b2d93a26b2b09d9946dafdc153b2f5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.239.0/mo-0.239.0-aarch64-apple-darwin.tar.gz"
      sha256 "06aa47a7356d786cec9790266fadd551d4cc890a0c1d27fa5887c5c22c6c1889"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.239.0/mo-0.239.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a54f393cc98812015ca6db09c059fd2f0260e6cea793c73c1ca1a1e6012bd513"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.239.0/mo-0.239.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9413fe8ecccea5e43a54b4f84df2860ccebdacf69dbdf9e5093f6fac5ee91e5c"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
