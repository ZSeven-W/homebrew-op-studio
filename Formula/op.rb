class Op < Formula
  desc "OP Studio command-line tool"
  homepage "https://github.com/zseven-w/op-studio"
  version "0.10.0"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-aarch64.tar.gz"
      sha256 "0829a4856b251d083723c7b92a8af38eb5bf25fb8115227c5f0e66fa124c4b35"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-x86_64.tar.gz"
      sha256 "3675898b948783fdb82d1206d1a71005f9814732d06746fda1dfed2f661a2e0a"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-aarch64.tar.gz"
      sha256 "4039728d93bae293c0c5ff8dd95e49da6e04864f0975133b19b2c4988d186b3b"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-x86_64.tar.gz"
      sha256 "d3f50e856f667db5e2f869c4dfcecdb773644650918c55bc1cd6272a87bbbb7c"
    end
  end

  def install
    bin.install "op"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/op --version")
  end
end
