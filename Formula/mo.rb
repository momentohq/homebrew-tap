class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.212.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "97dd89e0422fb9460604eb2b6b7bec6f9c39fc8a597c8f645e1daeb987278174"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9b6a9fb1bdb783de1e42900ef110d4bf9607de6a179a25adfea2db324c30f508"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.0/mo-0.212.0-x86_64-apple-darwin.tar.gz"
      sha256 "3626ecea1c4dace8341206365f1b9e800186e5bfb79ae02a15ad79add9b3f7d2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.0/mo-0.212.0-aarch64-apple-darwin.tar.gz"
      sha256 "483082f314cb8a9e3d77bb921a68707553695c71fc51a4b0ba889bb9a53227e5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.0/mo-0.212.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "a4e778f67fdfd54cc8d278e8e12226f388649050b9d54197101b19e0cb5dabd6"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.212.0/mo-0.212.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c32dabcb7ce66ca5b3d1c359001cc8e468e1832a009224a84f4ff659b8d64f0a"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
