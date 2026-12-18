class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.278.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ceb7c636f5b70fb0e0526786d3852fed5ddfdf5ef2286966ee231e5a954c7414"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "240308e70954326effff2240fc41366f51b8a1bfb34129db94ecfd0b16a675fa"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.278.0/mo-0.278.0-x86_64-apple-darwin.tar.gz"
      sha256 "e4d1e7ab56c26b75d81cc1ba7d59a59af3b18ef0d306b606fe4a5a69526c1147"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.278.0/mo-0.278.0-aarch64-apple-darwin.tar.gz"
      sha256 "c42653b331f2d76ad99f4a3db43b70454f663132efbc5e42d7ada10eb41b57fe"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.278.0/mo-0.278.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c1efec52c8ba5b54afed666efd14d15fc993e6f5d11b0ca667966e7b7e18f13"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.278.0/mo-0.278.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06b26ba900e01b80150ec3232ebfadc9aa67f6dd9dcfef162030aea355f188ee"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
