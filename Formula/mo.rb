class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.204.0/mo-0.204.0-x86_64-apple-darwin.tar.gz"
      sha256 "6ab41d596ca8477774adb772ca6600a3f5d2037f700a5a9f5928ec85dd6c9d0a"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.204.0/mo-0.204.0-aarch64-apple-darwin.tar.gz"
      sha256 "e94d1da1c72cc41b80f3f536b6e830c2c90cb6ec4d545c895893ec8b7b37fe84"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.204.0/mo-0.204.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c3add188ceca7ae234c8ad0ecf64c7322e81b781ad4cf5d2ad9d7360c2d2d4a5"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.204.0/mo-0.204.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3d764bb4bc5249a80534b5f26b628224e638a997cc1db21a787d394e87461cb7"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
