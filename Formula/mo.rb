class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.211.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "36b167f0c1251383051b915e9e0fa876bede799779df673e3704b7169e3fa6ef"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "80f6106727ad5ec64ea8dc3f5493b07528c4f75dd9fb820dd0565e92e0869695"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-x86_64-apple-darwin.tar.gz"
      sha256 "381edf7fef95c2e4c93a9c573159537d7450619a779f94b200388a663bd4127f"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-aarch64-apple-darwin.tar.gz"
      sha256 "cfb2524f2b669561f66801a6256b8264ecce10ca9cf991e7e002bf78e37cd164"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8fdd0d469becaef59d8c774121c9d5ba47a55b17000322356cb28dd4efcf3369"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.211.0/mo-0.211.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9c92f20cca9afcfc0904b41de5b8a9748fe913a4f856d5fd68c3559120f60ecc"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
