class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.230.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "bc0e9d941209e1621dd703dde8ec9927f901bae8464bb399b3b3625f655eee8a"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "73856fe4fd3247735788d27089468adf44e9c765d6e2ce883d27b00696faa30d"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.230.0/mo-0.230.0-x86_64-apple-darwin.tar.gz"
      sha256 "270c2f22f72a8c656c5b5d0d111d90cdde4d39f2c8176d339068172b3fa91296"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.230.0/mo-0.230.0-aarch64-apple-darwin.tar.gz"
      sha256 "66883ca9935216926914be228e8c58398a6b3d9969b498a7259b0f1c0e9a0f94"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.230.0/mo-0.230.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4bc4a0b2281e199f59ae9a74c3036c1d4aaf8a90f00b346599e26baa382243d1"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.230.0/mo-0.230.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "2950efbf4691fa4a8b5c618673510d043f560d20fa82b96a4ef7f81fd939103c"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
