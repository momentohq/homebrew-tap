class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.205.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "d421cb79f8bfc970666781483f41ae75a77751777a091c075e0229339b2f166c"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "9815a252780eae8f7abb9633d5e6eed52449236b3ca570bb6656d2f13a62989f"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.205.0/mo-0.205.0-x86_64-apple-darwin.tar.gz"
      sha256 "2db4913d65553b5b284452ddb868a7fffac53f5ff54f33131e5a6907bf68b836"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.205.0/mo-0.205.0-aarch64-apple-darwin.tar.gz"
      sha256 "e3df6b17bac2984643084036caa915b8b76e6cd6859477675aabf9a74ed41f64"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.205.0/mo-0.205.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3c9764ba8478e18ca8ae386b850924c05b14de3e4ab946a340403a125a4b4345"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.205.0/mo-0.205.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "7805a7708f04d2bd8331007bc8b4ae943c46bd2c6956fbebf7a3a75550c5aa24"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
