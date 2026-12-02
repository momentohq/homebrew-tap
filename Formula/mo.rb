class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.212.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "9776a19b42f40bdd21445affd153d4e3a516b7a5a5d271d9ae9e93528b974671"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "266c5039d26649d51396ed1fab81fc4a06cea3dc29e466c98d005d85aaf5c628"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.1/mo-0.212.1-x86_64-apple-darwin.tar.gz"
      sha256 "81bb38e6a714c5e5acf7cfd1291aa65b73f0a7050a91aa764cf81e66a7ea41e4"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.1/mo-0.212.1-aarch64-apple-darwin.tar.gz"
      sha256 "5b94d0011478b461584e93800edc3c80da10b5a0464d2c8a4ae556ba84312e7e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.1/mo-0.212.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cfa6affe4e18ffc13b8e6ad1b23b6a65d91177337aa1b25f4029c1cee52622e7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.1/mo-0.212.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e3c0e7a442a1b41cadc40ce85d591b49a4207aca0e44ec218a0c9d63f25f4633"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
