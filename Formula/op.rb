class Op < Formula
  desc "OP Studio command-line tool"
  homepage "https://github.com/zseven-w/op-studio"
  version "0.10.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-aarch64.tar.gz"
      sha256 "598b9ff323a07f322ba32fe014db8022a0a9c0f2e300475552738c8cc983ebd2"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-x86_64.tar.gz"
      sha256 "3daf3373e4d16c2f77b0128907da9a5941b737fffe82141b037de95b456952c1"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-aarch64.tar.gz"
      sha256 "0f0453645506597a07ef7bcfa65c203076b75ce8d6fa9c136705aa464a542775"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-x86_64.tar.gz"
      sha256 "fafd268443ef1d1b5e855a7cc58c869af904dcec55f1885bd7defdf94228bb75"
    end
  end

  def install
    bin.install "op"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/op --version")
  end
end
