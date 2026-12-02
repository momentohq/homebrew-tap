class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.213.0/mo-0.213.0-x86_64-apple-darwin.tar.gz"
      sha256 "2738d7c2116f0d770ea1a61b483d5501593b3d9591115e49fefe90eb2391afe2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.213.0/mo-0.213.0-aarch64-apple-darwin.tar.gz"
      sha256 "a388e34265680a87d5c785ba46ab7eacb1a0becef285fef78c1ac4b9021911eb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.213.0/mo-0.213.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6e0ab3253c57bc4f5009d0a36b9641f06b9131fdb3baf2303d3120ebf3665148"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.213.0/mo-0.213.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e828b023444ea9a354ecd7027f2c2c88454cfd07bd29dda0194c493a7eae5239"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
