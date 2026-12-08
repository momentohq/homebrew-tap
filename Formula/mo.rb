class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.247.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "8fdcfdaab6ec9aa597d666b9f1a73c9396763c6a073f3a69fcbfdf67a34dfb56"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "b3c174bee008bf0a02832a28252db5aa05f9bcadfd65733304651f7f4d7b11f2"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.247.0/mo-0.247.0-x86_64-apple-darwin.tar.gz"
      sha256 "cd676972926bae8e5450d8d4b94b1c114e3ad97295a4bc0275706b6d5ff2b033"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.247.0/mo-0.247.0-aarch64-apple-darwin.tar.gz"
      sha256 "ce5ba200e64969f67160552115b4326c0c2e95414e484e11e39edf8a5ea51ae5"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.247.0/mo-0.247.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "9c64766f8c58bad2c4f20a0d6b3b55521c0c594c05672ad61878d47c5c601edc"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.247.0/mo-0.247.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "567a6729b0684f5887ea6420190cf5b3542d2553cb5e2190fa7ca380df5673cd"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
