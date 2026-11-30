class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.203.0"
    rebuild 1
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "0fa56b5b45b415e7e373778f10276d38aa96dc4203256c24a1fc09594a6afe47"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1db6f8fc84f558639b292765206b674d816c6673cb4d57d270e58e55862943cc"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.203.0/mo-0.203.0-x86_64-apple-darwin.tar.gz"
      sha256 "e7139b05ff909e59f25fdd23c9ca1b313fb54b83513ceb5d973ee299086069af"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.203.0/mo-0.203.0-aarch64-apple-darwin.tar.gz"
      sha256 "22b915a5bd70ef968e6953da9eeccb838204e521fcbc0c6825221b9d4e6d6eef"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.203.0/mo-0.203.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3168b0d62aa77b79777385ab67943dfa90764ad4e684480a82f608b9cdadeb0d"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.203.0/mo-0.203.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a895090fff2ab74db2ecdfaccff26979ffcb35d92cb3e5c1a83e7f1bffcb91a8"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
