class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.221.0/mo-0.221.0-x86_64-apple-darwin.tar.gz"
      sha256 "1ce359f42f6af19488fddb55eb90d5e70fc4eb69eb1e13793897c111bd4e658d"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.221.0/mo-0.221.0-aarch64-apple-darwin.tar.gz"
      sha256 "f4922e54047853a10e87e00b032829c6d29367b9c72e126dbbdd240e5c66314b"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.221.0/mo-0.221.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "e6ba74580646a9c1e5ea32f1fb71da9a220a17e067854a58b69f5c8347d4a6a6"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.221.0/mo-0.221.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8f4decf63485f121bab44e78bca4a7fe7eda4de493e43d739523f31fa3d24dd7"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
