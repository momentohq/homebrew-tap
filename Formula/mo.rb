class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.244.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "63cdca51ea1f2a651111699059df0e5acba5e41d60484be4b3892f6c4ffea4f6"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7c3c1e09617fba654f175aa84ca06f1225a62679b138be63f4997e491da4b26c"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.244.0/mo-0.244.0-x86_64-apple-darwin.tar.gz"
      sha256 "5dd94e63195712f96e4848198e1ef0eeee24d330a03c611384d9dee3528583c9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.244.0/mo-0.244.0-aarch64-apple-darwin.tar.gz"
      sha256 "ab0708f732c62c4b3bf885913e769d80a77fbe07e66be2cb53950d2e327b8e0f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.244.0/mo-0.244.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0a26961e6b0d85e8d2f25b19aed970ac038380ab7466da4a0634abad844b0186"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.244.0/mo-0.244.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cf2786eb9fcf5ed5943aa12d5eefd76232a25c3ab35b233d6cfd9e3c43d1b0b7"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
