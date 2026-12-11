class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.257.0/mo-0.257.0-x86_64-apple-darwin.tar.gz"
      sha256 "e49ed2cf0fb122c6d7062b8438a19f330a2798b77169eb9ee43521262ce1743b"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.257.0/mo-0.257.0-aarch64-apple-darwin.tar.gz"
      sha256 "f8876c1365e2cafcb5bae5b5ca46591e93ccaecd69791080daf3f43368f42538"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.257.0/mo-0.257.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4f00826742e1ad3b2e47e09114b471d632834218ba782d536b7e94b053c350b7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.257.0/mo-0.257.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6cfe87f7d0018442b8d9ef4484bb43139587fa99d0e99c4cee256db1ce54fadc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
