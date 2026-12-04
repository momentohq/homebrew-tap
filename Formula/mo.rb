class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.226.0/mo-0.226.0-x86_64-apple-darwin.tar.gz"
      sha256 "dd561fd7fd5845e980f63bb7afe1d6299ee365d755c9e3c1c15672c5541446c9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.226.0/mo-0.226.0-aarch64-apple-darwin.tar.gz"
      sha256 "c13cdcdffc83c5f50b21b8a091608e56cc65a18e9c1c23612b972acc8e33c74f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.226.0/mo-0.226.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8134d819e4e0264cfc484fb1647869d709ea7a233c897d357ff983f8eb41a7b5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.226.0/mo-0.226.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cb7f55869125a4c5ce2cb19fa36125926dff9e0438084ca4b704a3767080801c"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
