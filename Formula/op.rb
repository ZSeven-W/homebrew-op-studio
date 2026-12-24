class Op < Formula
  desc "OP Studio command-line tool"
  homepage "https://github.com/zseven-w/op-studio"
  version "0.11.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-aarch64.tar.gz"
      sha256 "fdc16f4e78f303fac7f217ed23059ac621cb3c5776be779d8467842c4d7fa2f3"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-x86_64.tar.gz"
      sha256 "05d0a63170074e0aaf54010e28e72540645ca3f7a58cb11e250d568636e9d928"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-aarch64.tar.gz"
      sha256 "3927beaf8375f41f3220f78489a2db09ff3c06403d56a2c7d21adf8a042c52d5"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-x86_64.tar.gz"
      sha256 "8294a12303383d6575e70b9a9ea0e231acfa2f092b554112dd96ee060d0e5887"
    end
  end

  def install
    bin.install "op"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/op --version")
  end
end
