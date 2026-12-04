class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.224.0/mo-0.224.0-x86_64-apple-darwin.tar.gz"
      sha256 "7a5dd6ad35a980cd59f5fbacf601b5eb931a77792c9d90ee6f723ba41b8bd856"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.224.0/mo-0.224.0-aarch64-apple-darwin.tar.gz"
      sha256 "5d13cb4558403a812b9de938bcdfdaa4884576d03a60888fb4fa11feff5021e7"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.224.0/mo-0.224.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "321a56d615f2e6de4b36de10336f7b09ae80f79096577b5cce232db95a2d620a"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.224.0/mo-0.224.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3211acfd6ceb00cc9beba48447d404be0bf6b47f3b505801692e8e35dc0dfb0c"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
