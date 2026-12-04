class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.229.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "00fdf1b5d208793b7713aa4ad8a83deecc2df84a085e432f2878012417e893bc"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ef07ee4af67283dc4cabc31b563fd26ea4f3f9ec30d9032a6463193919794245"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.229.0/mo-0.229.0-x86_64-apple-darwin.tar.gz"
      sha256 "b4679110d5583160265d019b645224306332a6d0568084149a80012e7c345b8f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.229.0/mo-0.229.0-aarch64-apple-darwin.tar.gz"
      sha256 "a6c5837752a5b1c286aef6eaafd7e3ec8fd5ff43f253c59b7535a56f378f285a"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.229.0/mo-0.229.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f9ba688f8dd6cf19c3730db3f943ffcd1c5ee562f63365cd1fa182990c2a414f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.229.0/mo-0.229.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "6a53ab9ce24e8a47c32d521af63c4713d5b98a4d8c7a27b49be7897b34d94c0d"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
