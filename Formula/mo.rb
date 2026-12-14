class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.263.0/mo-0.263.0-x86_64-apple-darwin.tar.gz"
      sha256 "3ee5d30367dc697fedbd41a8811ee4f8f2daeb93cc9c593fe7fae09b416bf157"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.263.0/mo-0.263.0-aarch64-apple-darwin.tar.gz"
      sha256 "ba2182b1586e1d4b1350fb0260702fa88770e39583d456dc12d10bbf1ad56af5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.263.0/mo-0.263.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "69c7ab8fb3b14f258178fce0e63caa0c9bf8285bbd2686e3489087d2dbefee03"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.263.0/mo-0.263.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dffb16420dd5d24f647e3309515adf7a3384006b277e9cbeeadb059a302df4cc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
