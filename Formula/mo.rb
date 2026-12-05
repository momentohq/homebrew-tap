class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.232.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "bedd5c00676805cb1dd0be9bbbf19518ca6a5a7aa735aea7be0233ac03235b33"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6940631a7b6fd6635177cf79d2e943fb383f5ca03c852cd03af34623aa911def"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.232.0/mo-0.232.0-x86_64-apple-darwin.tar.gz"
      sha256 "504a468ff75e663070b8e0b25dde320955bca7fe33f7cb85cb895ddb051ad941"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.232.0/mo-0.232.0-aarch64-apple-darwin.tar.gz"
      sha256 "3cba2484a4141b62c0226227e6ee88c1c08109c8448194ed7c04213f683b49b3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.232.0/mo-0.232.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0dfcd475008cec3aa681d0cdcf429ed021da7a76323834fe5e59a235fe0ae86e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.232.0/mo-0.232.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c6208877819f32e0b7c381f27c1da64d2c6bbf6e3e79e4df6134e4bba755b402"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
