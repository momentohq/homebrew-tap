class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.250.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "7759500507dd6b11448360e9821a8d4a8e53893a43c3bf9c29ee263e25060648"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "f3be5a7231920623e69db91e10bdc1cfcf34d0d94386abf354ede5ceb6299445"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.250.0/mo-0.250.0-x86_64-apple-darwin.tar.gz"
      sha256 "d436289282988e0446cc83516f7eb34f7b7e771c711b7a534e4899a5013838c9"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.250.0/mo-0.250.0-aarch64-apple-darwin.tar.gz"
      sha256 "3a494038218387eae0c6c8f4151ee8626d7da6f94460d7c69b18a7838c3bd444"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.250.0/mo-0.250.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9638f88b101415f6fafa685c6d374426851ca236a4ada4837f8885ad365daf11"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.250.0/mo-0.250.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e626a7a0ba6ff8fd88d375eb20331ef43bf8762f95cacd8bf8bf35700e3232a6"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
