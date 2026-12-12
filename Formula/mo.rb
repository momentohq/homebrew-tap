class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.262.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "18a69326b8487867b6fe0c9443cb1013bad55bbeeaaaa285f621b968d5e0a626"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "2d1493f58674ce9e8dbedff5d83c7ae04a6c7eda9b5f0772a2e4f4285e59bf91"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.262.0/mo-0.262.0-x86_64-apple-darwin.tar.gz"
      sha256 "13b74dc4e8687526fd2a69e6c050a86fb8baa7883c30946e965a33c7e7c26899"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.262.0/mo-0.262.0-aarch64-apple-darwin.tar.gz"
      sha256 "be5f3dd4fcbed9e28172bc4207c33402efc4d0cc3b55b3c3dd01159d92e6aefe"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.262.0/mo-0.262.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "258848ae908e259615a76bbc9f1579c1d98ad98809a67898e96f96474f0cef0b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.262.0/mo-0.262.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e920f69157ac19b91a1e37197e50c2ce3191785e7cb6083a98d6f58dce8a8e06"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
