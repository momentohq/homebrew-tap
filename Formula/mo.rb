class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-x86_64-apple-darwin.tar.gz"
      sha256 "381edf7fef95c2e4c93a9c573159537d7450619a779f94b200388a663bd4127f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-aarch64-apple-darwin.tar.gz"
      sha256 "cfb2524f2b669561f66801a6256b8264ecce10ca9cf991e7e002bf78e37cd164"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fdd0d469becaef59d8c774121c9d5ba47a55b17000322356cb28dd4efcf3369"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c92f20cca9afcfc0904b41de5b8a9748fe913a4f856d5fd68c3559120f60ecc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
