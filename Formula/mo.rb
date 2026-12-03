class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.217.0/mo-0.217.0-x86_64-apple-darwin.tar.gz"
      sha256 "bfde68977c15ce87a6a3b0950dacd04bbc3328ac835e158ca6e5dae93664853c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.217.0/mo-0.217.0-aarch64-apple-darwin.tar.gz"
      sha256 "6ac454fd51e919ac94f12d74fdcc1cb196682537ec08739257dd36bddb11b723"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.217.0/mo-0.217.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4eab8a6da3d4cb2b9e3f5bc5f0258733f9b714cf7b0787289501aafc06dbaf23"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.217.0/mo-0.217.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "aee89bc70ebaebfca06d3a2d5702cd99d846972b5437b2112bd213d2ef4f2b7b"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
