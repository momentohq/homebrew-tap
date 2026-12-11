class Mo < Formula
  desc "Command-line client"
  homepage "https://gomomento.ai"

  bottle do
    root_url "https://github.com/momentohq/homebrew-tap/releases/download/mo-0.258.0"
    sha256 cellar: :any_skip_relocation, arm64_tahoe:  "fd86ad49dced16575935caa0d969a0d4f8194137eefc215abf5dad321fa626b4"
    sha256 cellar: :any_skip_relocation, x86_64_linux: "8d31a57b55ca676a663d906918b333159af383b40b7c282b3c45c42a57eb1c83"
  end

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.258.0/mo-0.258.0-x86_64-apple-darwin.tar.gz"
      sha256 "dbd5b17b51d8786d7607b7851553f457745b74ff64ef6a6ecfb6908fecbf7691"
    end
    if Hardware::CPU.arm?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.258.0/mo-0.258.0-aarch64-apple-darwin.tar.gz"
      sha256 "40a36f3360642e2775755680c53a07b92de1422d170f464a57e4d573ddb0dc61"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.258.0/mo-0.258.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "47bdd46b89ab92076d77e77b00a9d0047dfdef23219e631ea3caabdc7987ce36"
    end
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/momentohq/homebrew-tap/releases/download/mo-src-0.258.0/mo-0.258.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "f617a830027a07ff42dd3af6926245dafec8cba4e8fdb9387f6dfac35795a717"
    end
  end

  def install
    bin.install "mo"
  end

  test do
    assert_match(/^mo \d+\.\d+\.\d+/, shell_output("#{bin}/mo --version"))
  end
end
