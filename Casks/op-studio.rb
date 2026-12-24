cask "op-studio" do
  version "0.10.2"

  on_arm do
    sha256 "3bb3149367d84e8edd505cfdd0146422db835acd3e3616a17af4c6657859e059"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-arm64-mac.dmg"
  end
  on_intel do
    sha256 "1aec541d67590fb6665e8d837855d7771272600bb4455211a1fc0817cda6e45d"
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
