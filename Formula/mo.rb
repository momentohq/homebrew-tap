class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.207.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "4b684270823dfca05c7769792f574086c109f73b2bda53978dba3737621be4c3"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6efcc9ae94a52b531bc7f8a85bf7294c15508b57ce723361e5b9da06fd1238d1"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.207.0/mo-0.207.0-x86_64-apple-darwin.tar.gz"
      sha256 "ea50214c8890b069c3611353d1fd698e9a27f303886445185d0db803761f4d99"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.207.0/mo-0.207.0-aarch64-apple-darwin.tar.gz"
      sha256 "042525505b0c0850887c7bb9c35a1e5912b39670bd9e67ae00c2b955bd8a54eb"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.207.0/mo-0.207.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0eecdaf41a8fa3ca8ecedd16232a4484f3ce6db967e0a1d0616f80376c203d21"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.207.0/mo-0.207.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a5ee682ceccb3fc85ae56ae462326e50aa92f387605b37775e184aa1c3fb6c6b"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
