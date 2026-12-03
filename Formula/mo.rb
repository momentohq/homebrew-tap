class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.216.0/mo-0.216.0-x86_64-apple-darwin.tar.gz"
      sha256 "a9e0964219c00498406eb2edf20b866dbfb936abb3c07edf064fb3c1e3293192"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.216.0/mo-0.216.0-aarch64-apple-darwin.tar.gz"
      sha256 "b52599d77a2fbd0d067cdb465879b4f4862543bd9194220e0f9cef7c34a77e7b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.216.0/mo-0.216.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "160fe312e4ffc49cd86a8377848a29026f0aecacb9140394bf6c3924f7532066"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.216.0/mo-0.216.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b51e0b6343e0042c43d50f5ff179ad4865d8088f80cbf74813376f838fa7fb64"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
