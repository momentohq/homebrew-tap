class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.243.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "dbb7b201895282cebc2076e71fd58277c2118b8d539e7ddb2f7d1497d9b6306a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e3683ec20f4c197442242207263b620630e2e9b58b61dc6ec1bfdd82747be545"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.243.0/mo-0.243.0-x86_64-apple-darwin.tar.gz"
      sha256 "4071254b8c84760a321a41b36009c5005a59e0d7c261f248c59ccc84c48f743a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.243.0/mo-0.243.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8f29712b1121c6fda15bcf635b2f6673429b7a6f2d0c100b428771e5f87fab2"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.243.0/mo-0.243.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c6f217aac8711291ce168ac5266d64d5f3a32c968c5278e7ce990c5e18833d85"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.243.0/mo-0.243.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8c1db37d3b6b6f8feae0b3e3c6e9a911e882f251f7528490a31f0b95b95fecc0"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
