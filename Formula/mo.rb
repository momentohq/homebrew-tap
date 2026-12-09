class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.249.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "da431a1b0eaa3b589cb1b315e91895e710ae54fc93d45812f818bca59daa6ef5"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "497138768abee95db869dbbce84bf1567a626ba860c0bee396dc48a31f9049fc"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.249.0/mo-0.249.0-x86_64-apple-darwin.tar.gz"
      sha256 "8018cc4e39f5d7b342f99748dbd24cb38a827559889ea09602a3301642eaa119"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.249.0/mo-0.249.0-aarch64-apple-darwin.tar.gz"
      sha256 "b2aeaa3bc8222d00040e91e4bd1605444f6b20f65b1d1ef641335326cd7a2ea1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.249.0/mo-0.249.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "057c1858d8b0fca146e1bf0c407f84fdc856fd8d9941495a16cde8daf56e27c7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.249.0/mo-0.249.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "1b3dce3c53459c1f4c5f040355c76171a776c651bb7d557f2e3e2d6de70bec8f"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
