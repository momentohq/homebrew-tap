class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.280.1"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "4df57dc982658adf17ceba5cf02c36578b035cf202f83130532efdef7fdfb649"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "c7e604c7e6ee265452df056ae8244b22bd669ea47e63e44c65f4c12c4b5170bf"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.1/mo-0.280.1-x86_64-apple-darwin.tar.gz"
      sha256 "364474a8abc41fa343e7b4c680469f406225bebb6dac1f6a8fd1e3fdbb8e460c"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.1/mo-0.280.1-aarch64-apple-darwin.tar.gz"
      sha256 "e6f5a34d2fa0fd4dfa2d2ee031f5cf451ba2d5043e4b39f00a47ba55f20403b0"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.1/mo-0.280.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "6a53d9307274d21da72c67f27ae02c1294fbe51fb2e4f7e37f37ccdc6784fb7f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.280.1/mo-0.280.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "63fb81f8e2346a53ceb5c339d4a767fa3874366e967df0877238445689dd0ebc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
