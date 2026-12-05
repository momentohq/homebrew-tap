class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.233.0/mo-0.233.0-x86_64-apple-darwin.tar.gz"
      sha256 "b3354bf1bb3000d16edb8b504a64c4248b990ded8784e4af6f160ac44526c047"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.233.0/mo-0.233.0-aarch64-apple-darwin.tar.gz"
      sha256 "770e3e9a5e4f5ec5c9859e5ebdfb1f7381fcf27c75cbc8f784da8679ffad0097"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.233.0/mo-0.233.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47e64d390ce3b0fac3fb9f8b98195f690adf570059686b4834e2fa73dbfc9265"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.233.0/mo-0.233.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "28f7529dee46dc5e6c7f20d46b4c5831510bcb7af42d6b813d8ba14b687e1951"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
