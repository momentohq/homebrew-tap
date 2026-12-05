class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.231.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "4fac96dc877252e25bbdcab777a72c6ee256f9d9a1575bd480ff34aa175f1f9f"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9e0d5b0515ffc09808f2b0399ecf824c5a4f628db8b8948203037da6e6fac951"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.231.0/mo-0.231.0-x86_64-apple-darwin.tar.gz"
      sha256 "8a9864b3b82d1aec39bfa92fc70584761f10d12cbcd3c098fcb2852b77d3bd6d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.231.0/mo-0.231.0-aarch64-apple-darwin.tar.gz"
      sha256 "a76fcb048ee12aa25da65abc2825477d2560325f222f2cc97e0d8a1f90dd07a8"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.231.0/mo-0.231.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "faa7587c53bc17c2b0e269b5cf194a45477e54104db9d11a2fa2bd94db9ff19a"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.231.0/mo-0.231.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "bbac1fb46f209974f55e846f371462ed3ffc97862a5c6904a00d54d5011f9ee5"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
