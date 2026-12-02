class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.209.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d2ff0f4563ad4adb094bfb069045e2c5e1502845a719f72c0f66f9226d896274"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "d2714dd17e68b552e9c468a19b6e5554c7c01dbbc320d3fc3f006cd62fc85d20"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.209.0/mo-0.209.0-x86_64-apple-darwin.tar.gz"
      sha256 "9048538bae06430ede18c33409b0ef9f176686097fd6cdb2f19e0f17e99a29b3"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.209.0/mo-0.209.0-aarch64-apple-darwin.tar.gz"
      sha256 "5ff86c659f68d87e3eaefb52e98c842dc508a0c76656657c166db1dc8b715ca4"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.209.0/mo-0.209.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "caefa7a86f77cb1b8578d41ff6d193efef545fb83757a84bd81039b45a56e034"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.209.0/mo-0.209.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "06a36678669d142015e100ad63c02b6a19704f46fd1d0405280bdb3bc1743c9c"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
