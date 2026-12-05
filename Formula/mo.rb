class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.238.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d88e2581bece5e6e4627d6e5ea0398e3ba279871f9d2cc1ecc4dfb16c121661b"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "fb94d45ca9b10109b2f449159c66260640366bd7d8785c5d117bb2b3896c35ff"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.238.0/mo-0.238.0-x86_64-apple-darwin.tar.gz"
      sha256 "1f5289515599a31160aa47f957865e3e835ccd1fd8ea573d2daf185e06c7aca7"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.238.0/mo-0.238.0-aarch64-apple-darwin.tar.gz"
      sha256 "33610384f84127dfa0caa7822a64e026dbcdede8bdfd450dc79631efe4fbc7c0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.238.0/mo-0.238.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "22d86c7d6542b4b14056e0680fc049eeb50edf5c39aece78afda4207e8de5bf7"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.238.0/mo-0.238.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "328a7f4e56eb5959f566609a83a8a18555f44fcfa9a2d88e5092ee40325bd7ea"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
