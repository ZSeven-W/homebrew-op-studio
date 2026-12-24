cask "op-studio" do
  version "0.11.0"

  on_arm do
    sha256 "387e64a3c26c2900d49730e2ee577a67ea00a06c5585b04c57bef77abb4c17c7"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-arm64-mac.dmg"
  end
  on_intel do
    sha256 "7096d3dceffc114c8a6be3d8366ad7fd4c922c362f55caec67045f18d6ad9b54"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-x64-mac.dmg"
  end

  name "OP Studio"
  desc "Vector design, prototyping and 3D modelling tool"
  homepage "https://github.com/zseven-w/op-studio"

  app "OP Studio.app"

  zap trash: [
    "~/Library/Application Support/OpenPencil",
    "~/Library/Preferences/com.zseven-w.openpencil.plist",
    "~/Library/Preferences/dev.openpencil.app.plist",
    "~/Library/Caches/com.zseven-w.openpencil",
    "~/Library/Caches/dev.openpencil.app",
  ]
end
