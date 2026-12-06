class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.242.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "14ac5c9b3bfcc76ed05d5cdfbc30ea2814c7a03c4d18db2b06bfe766ed1ae0f0"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "dae18b01838337c97620c79600d1d34b05a67069749e0d179aed633b2b4a3af4"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.242.0/mo-0.242.0-x86_64-apple-darwin.tar.gz"
      sha256 "b18de62bdae7f6baf38d75191a3291725411d81b0e7d93afec72f04974cc3239"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.242.0/mo-0.242.0-aarch64-apple-darwin.tar.gz"
      sha256 "281bdbafa78c6f6d6c71b8716842969fabdb18d9dad8c696f7b7e7a6968f354f"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.242.0/mo-0.242.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "64d052da6fe1dd4893137f804a4aba02319867aa455c1596ad2bdd54c727d0e0"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.242.0/mo-0.242.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0251448ec15f4cb434477993872db23fc6622592e677243bbf7fa3c6dcb94eb8"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
