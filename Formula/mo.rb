class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.240.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "667e0d98375fc9ab1ee00c4c4164b1d3fdbb126dd4035ab75616d8d86025befa"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "e8ba95fccee76a99038e3942648424621d3c30137aab608cf6dbbf5cd282eff6"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.240.0/mo-0.240.0-x86_64-apple-darwin.tar.gz"
      sha256 "a53456db7d9301334dcd4a85ed6f8a44f349f0755fe12b5d67cd3fe09881ad2a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.240.0/mo-0.240.0-aarch64-apple-darwin.tar.gz"
      sha256 "41ab22279b6246934a8c52e02c84d873967109612761cb88add9f822b544c500"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.240.0/mo-0.240.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf9c13efb438b9cee8561675169b4ca35cfceb307e2dd2eb589667b264a6259e"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.240.0/mo-0.240.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "836bf816a9828aee96ac06db5fe809a78a4089a1d4f5b348f573b1b3e73a5ad4"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
