class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.280.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "f67952641bde61a5a6d6d3eaf0c1840dcab497c6a35d72859a00053dd6e12b67"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6764430376c8b85b4590ec57d68b4f3f35411678385f8b829d697830c253709d"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.0/mo-0.280.0-x86_64-apple-darwin.tar.gz"
      sha256 "33b5d9892a678bb6c8e684fa75f9f0e28bbec7fc0548277807bae49121dfa4cb"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.0/mo-0.280.0-aarch64-apple-darwin.tar.gz"
      sha256 "78637f25f4954b5a522fb812b19c0c36e81a66a65d438e1a7dd704add5fff12b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.0/mo-0.280.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1b6569eab6f51b58d5f34bdf812dd41520d7f6145a35730df447b3d71d41946b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.0/mo-0.280.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8bc6880a49498dda3c08cd5a5cd433b6faedc2c88b4c7c3471cf673550fd2f95"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
