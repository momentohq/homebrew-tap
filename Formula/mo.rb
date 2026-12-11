class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.260.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "eab1c365e5430956250fc2edc4d581edc142dc822235d15e9533b39aee9f108e"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "faf01d5eaa25787b384e7e8d0d25e2094c678376f5d5dec65b920f40f2f32701"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.260.0/mo-0.260.0-x86_64-apple-darwin.tar.gz"
      sha256 "6a84e2e8cb460730040f9005dfdee417619d3c12c417e9c33ac55cd836825c64"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.260.0/mo-0.260.0-aarch64-apple-darwin.tar.gz"
      sha256 "b5a8ef1a13a3bbc1b211ff1ae766f1c4a136745acafc319be843a1cd51bc8e97"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.260.0/mo-0.260.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "26c6760b714d63f18a503f097737998680f8c606227710a1f9302efaf36294d9"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.260.0/mo-0.260.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dc0098617931339fd6f5b3528e69887c0695e67792131fa49087e82e4e7eef80"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
