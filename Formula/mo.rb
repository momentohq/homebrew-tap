class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.246.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "53ee17f01b4f46a021fe25cca193920d229404a66470baeaf52906fb0a1286a6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dd800d51b0a6b72c72f141e6d34a7ae3a17bc0b3645692649f9a2e4f8d923088"
  end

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
