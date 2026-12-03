class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.214.0/mo-0.214.0-x86_64-apple-darwin.tar.gz"
      sha256 "fd1798074af254e89b220873eb2ecc02c4403621a3aca6b694d3a357a7501ea5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.214.0/mo-0.214.0-aarch64-apple-darwin.tar.gz"
      sha256 "3fb9289d784fe2d2af154ef2f1c8e5500d661fe3f8ca98a25e77933a8cb17a9f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.214.0/mo-0.214.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3ba670ed7c421fd04262eabe0381b758d0c20068e43923b1686980ec6fe45a1"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.214.0/mo-0.214.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7b7d8fd3200070adb74c88aef1c9dc053d9b5cd125065589ad2f372d25c45d3a"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
