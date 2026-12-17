class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.276.0/mo-0.276.0-x86_64-apple-darwin.tar.gz"
      sha256 "41749bc4e49d6123902637fc4831b937294d94d6765cd09d2b2e11e688282444"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.276.0/mo-0.276.0-aarch64-apple-darwin.tar.gz"
      sha256 "4b3b58dc4b21c5c3c036f93ed76ff917a4e5f4f29e3fc8971be857c5401cffda"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.276.0/mo-0.276.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "566df20f05c25fcb163fa349dbebbc00f884e580bb58279aaa1c98c6bd614a85"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.276.0/mo-0.276.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c14c2936fcdd897afc73cb2bc5c2f1f62a6a150f9d3ab8807392ed648f11e9a3"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
