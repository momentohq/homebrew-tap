class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.259.0/mo-0.259.0-x86_64-apple-darwin.tar.gz"
      sha256 "d59e1427ab2b05e7d8008f5f5414bf55a006af799e8e9dd4614cf80de07a79fd"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.259.0/mo-0.259.0-aarch64-apple-darwin.tar.gz"
      sha256 "5cfad5aa68ef0edb99a43e2e1516f64f62e93607393b0c80d42e997c53dcff60"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.259.0/mo-0.259.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4d9f8ea895c4a758c081b5294f630f52b1a42465d71c53faaadbe1ce53eb08c7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.259.0/mo-0.259.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4c50d02ddb9c142d8903c46d9d625bfc3150a4069b56d894ede3643e85b60cf1"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
