class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.255.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5cefdde2c8b6c9a4b8d81ec46585ec6b527fae1903fbcfc3edf159e625150ac2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "858bd0049fb262fe8c7083072fa8e642a482deaac2731c56eb9a70182e18ab87"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.255.0/mo-0.255.0-x86_64-apple-darwin.tar.gz"
      sha256 "1145480753c386f469ec4eb95d38182b2224fba13e9fe862b5fbcb6e855631f8"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.255.0/mo-0.255.0-aarch64-apple-darwin.tar.gz"
      sha256 "a850f883b39cbb2acbb28c4de21209df216d59d29f9ff182bd1eaf927b0f7889"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.255.0/mo-0.255.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "efb4f3b323216ff77685af8f643f466b1c8bfddc5fd381795962014f16cc36d6"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.255.0/mo-0.255.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "785657b824da6e705dbe059d9bceafd90e3aa488f5999fd4417d4b268384541d"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
