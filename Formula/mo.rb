class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.215.0/mo-0.215.0-x86_64-apple-darwin.tar.gz"
      sha256 "3d78fd706ae4ae4205c9de4b25d9a4bf65fcbf4d8121ccd5111bc5057f5349e7"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.215.0/mo-0.215.0-aarch64-apple-darwin.tar.gz"
      sha256 "7cc933469e8c8e5d1be9c78a7fd73a301d42d0d7e225b3cfdd853e65229443c0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.215.0/mo-0.215.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f5d9e3f4ae06dd172079c5b0f210f1d5ad460146918605b662ddd1147032c54"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.215.0/mo-0.215.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "780c14a604f1dc2f7506f7bb7c86e378164fcddd301da152c181ae40f851776c"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
