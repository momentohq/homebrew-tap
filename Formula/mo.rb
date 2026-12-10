class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.251.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "011ede6f09cab9b76419217cc66b2d089445f36926612621d3585c588304701d"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "58a97dc0d8714717a8f76342c3c93f451f4e449bb71b3abda93c768148f53383"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.251.0/mo-0.251.0-x86_64-apple-darwin.tar.gz"
      sha256 "e0ac8fc86577b2f62f5500b52ce34337927589943c89aaef1f6d43b19a7115ab"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.251.0/mo-0.251.0-aarch64-apple-darwin.tar.gz"
      sha256 "b88d61189939c686d30a02928af619be3cc92dc60d7dd2d2a5cf9f70465e5b8c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.251.0/mo-0.251.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a2bcb0a48b394a9d156a2842168e895b0988260b855f6712b06189e3f5cba100"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.251.0/mo-0.251.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "605cc6713803cce763f8aa73022aed1e98d055636eca705b3f116033ce5eeda1"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
