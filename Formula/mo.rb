class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.275.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "13e5ee869bb782295b773c885dfaaacc35364e0264ce36bcd259b43720f2f3ea"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ad82808a7300910116598827aab53ccd8ef1f0d8f9d65e3fd5172b6201b06908"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.275.0/mo-0.275.0-x86_64-apple-darwin.tar.gz"
      sha256 "2ed48e1b97adfc69378209000290df2e2f1345c7fc2aa531c33434345cb2d010"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.275.0/mo-0.275.0-aarch64-apple-darwin.tar.gz"
      sha256 "23daf4724dbfac723d3e5527f6474361984fc4dfb897007343cb4df619b3559b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.275.0/mo-0.275.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c8f1143c2994c4fa53b26fa5bdac96478dfcf0f5ee2baa69cd471d96b5d24059"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.275.0/mo-0.275.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "89655ae906b45e7efdc009ff3aa37eb3ecdb1b0da59b5f3c6975b1402a04c4ee"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
