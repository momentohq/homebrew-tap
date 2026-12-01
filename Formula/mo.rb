class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.206.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "5dd2299e514249b4b6155b135bb9c1b5e61623799da9f50683da78864d447dc2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "6decf8ff2b0b265d8dc988acd8ecdc1dcc653a67a74c02c111ea2f95f6739e08"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.206.0/mo-0.206.0-x86_64-apple-darwin.tar.gz"
      sha256 "ff84e28eb95705ea90d3d2bfef1856df5234430e357f7dde02f23b5fea809de1"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.206.0/mo-0.206.0-aarch64-apple-darwin.tar.gz"
      sha256 "99be6f558c6363c9616f8211a4922a74c874550e1b24cd0d3dcde6c375336d0c"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.206.0/mo-0.206.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "41a3eed61ee1d066a02757208942bb81d7c9ee7a7bac2d3be78320b411987f06"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.206.0/mo-0.206.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2d593e538097c85b9ec4b23d09b11e87c74e8cba16187a37c8370d21eef09bbc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
