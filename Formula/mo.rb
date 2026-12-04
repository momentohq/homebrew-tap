class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.222.0/mo-0.222.0-x86_64-apple-darwin.tar.gz"
      sha256 "c58b64004b3d63f898af91c5f1b3957d87dd5ec80ec87227aace0529b869319f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.222.0/mo-0.222.0-aarch64-apple-darwin.tar.gz"
      sha256 "27594add5a23fd3f37af96cbc9b2657b564dba7c07a0bea36d2fd1982ba6d739"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.222.0/mo-0.222.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3496fe290ddbb99bcf6dddc02e63094a130196dde0e0c6231a97867d680a5b14"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.222.0/mo-0.222.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6fb3a55dd1360ff017d6046bea276e1da7d3c74f5a95a27e38deaa8b4002554e"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
