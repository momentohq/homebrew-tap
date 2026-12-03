class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.219.0/mo-0.219.0-x86_64-apple-darwin.tar.gz"
      sha256 "6fc6ed688c9c85cf4c43016a6cdd9a9001e3491ff3c5840bcc242cfbde38216a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.219.0/mo-0.219.0-aarch64-apple-darwin.tar.gz"
      sha256 "efd39075cbb98eb21c451511d68455b839bb179bce594c0b3144d52c215c19b5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.219.0/mo-0.219.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "59732d1dcdc09b7d6e5b6bfa02d07663e9f5bb5e6d8699a32e37e4f7eea857a9"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.219.0/mo-0.219.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b5ae6cf16cfd2d6d51e9902da0182a0a7867ae291c0afd48d64c7e6f48a84ff"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
