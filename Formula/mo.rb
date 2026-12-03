class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.220.0/mo-0.220.0-x86_64-apple-darwin.tar.gz"
      sha256 "1e46012575f4a0d063b9d0f069ece96e78efb7dfcf368e931a2ab1cbe557bb33"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.220.0/mo-0.220.0-aarch64-apple-darwin.tar.gz"
      sha256 "92c66d31b40116f9cc6d4117da651d6fc64fdc73e1fe3425f393d1700acd4afc"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.220.0/mo-0.220.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "814b96858777d2c78e371a7f7ba0148be2b79ce0a904ce55ffca86aa5bf4a6a7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.220.0/mo-0.220.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aa256c643181fbefb29a2f0c1261e25d4cbd9b726884a9befd85344a09381cde"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
