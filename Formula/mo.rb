class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.228.0/mo-0.228.0-x86_64-apple-darwin.tar.gz"
      sha256 "7ca2272e8dd35d9566952ca3f7c37ef58b2ec0050e274391f0eaee92a29f3423"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.228.0/mo-0.228.0-aarch64-apple-darwin.tar.gz"
      sha256 "9e503dfcff3163e8be7d08b457c20300c1639479c072bf56d619d97939a54d5f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.228.0/mo-0.228.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bafe7201e9c264d6d30408a94c43e3b76c706dbc721680bf3aa947b9ee12ced0"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.228.0/mo-0.228.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e8df0afb3f0ab7aa0a86c396f76cb9ec649479933221c3d32ac69ebd9e3a74ef"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
