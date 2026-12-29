class Op < Formula
  desc "OP Studio command-line tool"
  homepage "https://github.com/zseven-w/op-studio"
  version "0.11.1"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-aarch64.tar.gz"
      sha256 "9121be99dba0da04f5c53a816f05dcb5c574f967499d4706f1772b56c8cca031"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-x86_64.tar.gz"
      sha256 "e77ca2e36c3731aae342960c953199b9865e4e3816b0c07b640729978e75c0b4"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-aarch64.tar.gz"
      sha256 "557bc56a67b5bf9df7c7147dda95ec2bbe46da9d2d76094a6b40ed01b10dfd84"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-x86_64.tar.gz"
      sha256 "69af6ee91fb9a110bdbe47808a853ade7a61a8987304b22c293166a2d541514c"
    end
  end

  def install
    bin.install "op"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/op --version")
  end
end
