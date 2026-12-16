class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.271.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1429aa0c9ec636350810bd933145fa21d29146380420a5d94afa9e4dcc280d6c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3e235b9cf72d3c696ca8a7a5f38b00201ca908eb5e658149d0bc48cd90536a15"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.271.0/mo-0.271.0-x86_64-apple-darwin.tar.gz"
      sha256 "2551ed40e18d96dfb9a63df848f3ce67e5c61b9c89ce9d71eeffdb05ebc834f5"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.271.0/mo-0.271.0-aarch64-apple-darwin.tar.gz"
      sha256 "6540e39916e453baa67985409833b075ab9610b7139062c28339c4e91a0122b6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.271.0/mo-0.271.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2c9cfe20feb808452c3b3414ae1bdd3ab9af546fc17dbb368e594926af868b35"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.271.0/mo-0.271.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "efdc8b2fd12df5fa0263836e7b767b70fd85e33f5bbfe6dedd66ea29d5637e92"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
