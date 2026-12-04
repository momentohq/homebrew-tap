class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.227.0/mo-0.227.0-x86_64-apple-darwin.tar.gz"
      sha256 "37fc1dd827fd1007f44da13cfd2dafdc80eac84a949a4fbbbeb9b23f10393d94"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.227.0/mo-0.227.0-aarch64-apple-darwin.tar.gz"
      sha256 "ca6c87a28326329dd0307565487ae0701900947554f06eed57f6edc8af0d9231"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.227.0/mo-0.227.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0b388cb66657eb46a8da3677c2080149c52f3fbfb1213a0c39b755ff0fd7f805"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.227.0/mo-0.227.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "0b4ffb89b8d346987dd68f8bf151be7d4719361ee1ce5b7514b34dfb6db680f9"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
