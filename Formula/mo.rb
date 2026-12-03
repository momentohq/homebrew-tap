class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.218.0/mo-0.218.0-x86_64-apple-darwin.tar.gz"
      sha256 "d098919c836965dc8db71b948ede01209a3fff9ec60afe97ed131157b82e6785"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.218.0/mo-0.218.0-aarch64-apple-darwin.tar.gz"
      sha256 "2e4794cf29ffe43fa8c0f70051cd00fb55be4b575b107dba62ddb97724b029ce"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.218.0/mo-0.218.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3f680d378f49c5e89f81fdf6201e6b4141021b649786a33372e13885fa984148"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.218.0/mo-0.218.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3a76be81ae29451f82cfe62492e014e8647a20b65f908a5d2bab191da7a4be99"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
