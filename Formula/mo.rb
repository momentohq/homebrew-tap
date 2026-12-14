class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.266.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "ec9a1219d9834cd657d518213269f0a96773dc64c8418db434f282707b52eb17"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "99f811ef75ab983fc0e8455c21cdf6c5909a494d9927f4372505851265dc426d"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.266.0/mo-0.266.0-x86_64-apple-darwin.tar.gz"
      sha256 "7fbb664477421479d424d6a715175719540e5c61fc26ba8d6329c0c284b8ac9b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.266.0/mo-0.266.0-aarch64-apple-darwin.tar.gz"
      sha256 "b3e2a93bb76358c7d79472efdcbdb9d5e8276df2581ba704110eeda225b6ef13"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.266.0/mo-0.266.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1c9d37599ec9a18612804eab2bf6309ad627b643ebc8b889bf70252da446d146"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.266.0/mo-0.266.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0366ad78c6bbae4ef9da9c0c1094a2d1355ea6677bc2275935ea16225ad011d3"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
