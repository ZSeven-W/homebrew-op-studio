class Op < Formula
  desc "OP Studio command-line tool"
  homepage "https://github.com/zseven-w/op-studio"
  version "0.11.2"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-aarch64.tar.gz"
      sha256 "8ca92af8e06b1ac8fb61e3322279eccf4fe5f6d653050e6bdf71b323511d080b"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-macos-x86_64.tar.gz"
      sha256 "41e77dbab8f2df514bef218642a394ca2e9c6cb7e9ae8eb2a5b8373e1d924738"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-aarch64.tar.gz"
      sha256 "d2701ebff9a74c1c2939da1d4d81655617911ff4e4dfdf321d453a701a0795dd"
    else
      url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/op-cli-linux-x86_64.tar.gz"
      sha256 "7453d37e185b3bfaccb2c2513dbaf43a951fdaf779ef1fbdb993396481a7266d"
    end
  end

  def install
    bin.install "op"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/op --version")
  end
end
