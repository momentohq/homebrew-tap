class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.264.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "326e2b427072981661636d89bff533feff645076e10bea0800a14c70930f6d44"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "ac20d8f8b71ed7d4289ecc7e9b8d45df084f0d0471a9f74434a0a4ef0805124b"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.264.0/mo-0.264.0-x86_64-apple-darwin.tar.gz"
      sha256 "29bdffa21df2ed8da656d4ef20afce43317a98c927fae05b6f31d1e7381583ec"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.264.0/mo-0.264.0-aarch64-apple-darwin.tar.gz"
      sha256 "4ffd486e6d78780019cec93551bd77ab6e916bcde412bc26deffdd62471621a1"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.264.0/mo-0.264.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "663c739634e44d97359925afe1857557c19877c0b1491eaf9a6a5a0f065a097f"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.264.0/mo-0.264.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3416760d6478b28241d7501cc7e8aecfffc83c9979211ca4a1ca7c69ada9688d"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
