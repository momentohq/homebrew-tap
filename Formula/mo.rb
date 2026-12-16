class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.270.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5fca85177ea86b04c6ee188b5ec00b34d80bc5cfcf34d8a50e01af2684804725"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7c35def657a5450b57517091ebeee5700ef062d7f7c44083ddc9251d383b4813"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.270.0/mo-0.270.0-x86_64-apple-darwin.tar.gz"
      sha256 "86ba6ff822c20fbf83feb66c9048b7c88c0398b1e9032d3ff5fa5d201bd84873"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.270.0/mo-0.270.0-aarch64-apple-darwin.tar.gz"
      sha256 "421b711a490ca8cfcf726bccf19c7fa09220f2242a444ae2446803672a88212a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.270.0/mo-0.270.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3a1acb4c513168a222f56e3db148ee91a81240f7413bfb3ae2ae8bcf26bc2fd9"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.270.0/mo-0.270.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9191598e9d11531a88003e26861c5bfa5b8e43dd211830c9c0f40376faa114d8"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
