class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.273.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "33435af4ce9c0fd77c96768c75aaeb8b4e9624cd4e1d1355cc422d24228d6c78"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "1d30ccc0ec7ea38358ec88b1916d369ffeb41b17a999059edaf3774229edd421"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.273.0/mo-0.273.0-x86_64-apple-darwin.tar.gz"
      sha256 "0b7a4886946d786186187ed69b027a3c4a066e9ba6448acb0383ce928644bc18"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.273.0/mo-0.273.0-aarch64-apple-darwin.tar.gz"
      sha256 "2a52858da48d3de9a144deb6c325b0e4da1383bb7a44fa4778c3666017aabe55"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.273.0/mo-0.273.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b12f697d4360a210bc852008e32a326814870eb843f577e8095cde0da568cb15"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.273.0/mo-0.273.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "250b516e2818f6dbbaa88e4d7a92786a1ac03907e9969ead2d5e4db664fd90f6"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
