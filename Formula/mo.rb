class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.210.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "1633f4d40ad36c763ffc3adacd4495f820ab14e28c386e1713dfd2ae7c9fc85e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f6513249ee6388eb43eafba82c8c2ee261362a77227e07bd22857837a236bc78"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.210.0/mo-0.210.0-x86_64-apple-darwin.tar.gz"
      sha256 "56f8f066a9b1231b39f12fda393e35b09c27effb4b11b751915d9a7c5c613965"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.210.0/mo-0.210.0-aarch64-apple-darwin.tar.gz"
      sha256 "90fba0b37e73af27a5b1323bacd03c8549eeccafdd52fc4c2220b68f67254d71"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.210.0/mo-0.210.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80f368dcda382354dca6ff7d0eff87c142ae64b9a26c2adb965ef2291b765693"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.210.0/mo-0.210.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0822ee185ab7fdfe0c61c8d16f2d76213c1cc38b35bf7edefb782a02bdb833bc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
