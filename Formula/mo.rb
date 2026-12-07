class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.246.0/mo-0.246.0-x86_64-apple-darwin.tar.gz"
      sha256 "6af02026d5095270e6f999cf103e1584b63432ae7dfb17cf37e0c5ae314d6e37"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.246.0/mo-0.246.0-aarch64-apple-darwin.tar.gz"
      sha256 "89dbad1285611c41d8a4e70cfd37661a885aacb98d2957781d0aef0cc4d52fbb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.246.0/mo-0.246.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce483ec91ab1cc93267c7662384ae71949eb44952ffdf49f6134d5eafdd0b97a"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.246.0/mo-0.246.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0d89d9ddf5e6fefc5e3096603aa41d5ef3989603a86d3a4d352e6f288f74f836"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
