class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.236.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8e83dbe62c6dbd04c48ddd1aead5c1378881d84a7133ee648fc574ca89d47ae1"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "de86657761b5cca9cad8ced064136f46e246a2d186a0cc5ddcbc28b30c3ccd58"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.236.0/mo-0.236.0-x86_64-apple-darwin.tar.gz"
      sha256 "8b3e13a54db9171b1ff6c9a580020f5992cbcefa70d87d68482d92d33f4b621c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.236.0/mo-0.236.0-aarch64-apple-darwin.tar.gz"
      sha256 "af5df44781844c474b61cc23f79a0f8f369c5e53b7b1a6551be3fbac2cc47334"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.236.0/mo-0.236.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4ab89632d59a04c3f5df21516f0475f76be4f0b711f196ba003f4176126cf796"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.236.0/mo-0.236.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "93b2a3fb166b638db91876550e644a3b2c640b86fed8fb0d104bfc70fd00bbb5"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
