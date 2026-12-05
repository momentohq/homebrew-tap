class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.234.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "cb5353b3195d211f04184852fb07c7b004fbf594ab934e188d8bbfd48b4e0fb2"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "bb3c3fe0e5fef44292f1cee36df325d7c6a7df14c72c6010f4d55f27b7756018"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.234.0/mo-0.234.0-x86_64-apple-darwin.tar.gz"
      sha256 "b7abaee9263fa8c696327809c0428c9b383eb77e3ac81c1974404526d7ee84bc"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.234.0/mo-0.234.0-aarch64-apple-darwin.tar.gz"
      sha256 "1fcd1695d8365ac883e798900a102a449e377c444654d710366593359d944e46"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.234.0/mo-0.234.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fa66cc6e8c3b33f401a7ecef9a88545eaa43962a770786988cd38721c457d59b"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.234.0/mo-0.234.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b4a134e661d0eede1bd02bcac35ed9ff179f874aae79a201d203e42e4077b2e5"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
