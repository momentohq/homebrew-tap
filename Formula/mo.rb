class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.272.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "665726382518d6ccc909ddc76cad5600afae2402b412cc5f2336d99c3d8328ec"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "3154e41ba1bc036ad85b10c6f04e7ff9bc45f51a9c0b3bd8e3761f348544c147"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.272.0/mo-0.272.0-x86_64-apple-darwin.tar.gz"
      sha256 "4e04f9183689564ffd4c93d73f599e51e82a1addd5e8e0ccc1b41f5d3164032d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.272.0/mo-0.272.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce794c5a576a9d83e4b5bc5de37afd5ecbdebe68c0e4ac2b61d60560f947f19e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.272.0/mo-0.272.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bc30fe84c36e002299c8563706400840e1f36b1cb844830c95367000fa061645"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.272.0/mo-0.272.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "5b73fc60e607f8695b9626de65d1514e835a2b704b0251262c8ed9efbdd20528"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
