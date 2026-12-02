class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.208.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "637800a428ebc020b976289a59f3879b4436437bf0535962d575d1784a9a0390"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8869985f735326052e7c25b950c53810809e3c8a8cbc3b7ac57494cf0b196bb9"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.208.0/mo-0.208.0-x86_64-apple-darwin.tar.gz"
      sha256 "b6c0f1f6278a38147d05a17b153202a7b17c25231c2ca08864a30e5b01c9a973"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.208.0/mo-0.208.0-aarch64-apple-darwin.tar.gz"
      sha256 "aa7bb7b472dab891ed102fcad965547ab822bbcf513e3808c84f54721a059650"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.208.0/mo-0.208.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4aa613101095902d002ee08936471fceb49bc24b6a559e0a21949920efd35400"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.208.0/mo-0.208.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8b7d05229350247edfcf4e2ef130503c483340cae77c88ce2173a0fb7cda447a"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
