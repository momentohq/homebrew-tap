class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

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
