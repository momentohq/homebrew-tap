class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.277.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "bbae9d166b8f9347b4a2103d1b9ba1b30cd085e25bd664726f2cf47cccc3c714"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "a128fffd9af1741da2e355c5b1c09917a70c3c51984f457965bf7538b0482c86"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.277.0/mo-0.277.0-x86_64-apple-darwin.tar.gz"
      sha256 "11c7d0c29784829b2540b1750ccd3a3c59bc2ee79566e520b6ed97b3c872463d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.277.0/mo-0.277.0-aarch64-apple-darwin.tar.gz"
      sha256 "a535df75b7567c47989089affef75123dcad4f91ea36cc3c9bc0b65f1c3d91e8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.277.0/mo-0.277.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a9bae736b9828c5c954926b45ec1d4c0fe7a1797403ab4d2d38778de0fb6289b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.277.0/mo-0.277.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "676a530c1c8716382025f314330a0991c893d3c8dcd780fe00e27d3017efe142"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
