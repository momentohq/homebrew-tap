class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.281.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "619117c4b1248c624746e7214235056ce7f54512cfbb8d4dfeaa27697814cb17"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "7d7a254d7c0832362fac0946ac4e08fa9a3ce7cea171c52cde58c309877fece6"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.281.0/mo-0.281.0-x86_64-apple-darwin.tar.gz"
      sha256 "cab56d742432478dbd4fe33e69180d8016ee2890827d83f384115e3078af46b2"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.281.0/mo-0.281.0-aarch64-apple-darwin.tar.gz"
      sha256 "e7dba389e454bdfab1dc72897857d9dfdf61c94500e0ecd7a4220fb5f590c97e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.281.0/mo-0.281.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "dd2ae5638b35037450a80a90cedd3c648929d843749fcaf99c29ad4b3dbe5409"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.281.0/mo-0.281.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c59b099308292c1f7086f1978ec7c8ce7acd7dc80113cb29533dab468b43d79d"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
