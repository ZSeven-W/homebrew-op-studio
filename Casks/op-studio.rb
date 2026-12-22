cask "op-studio" do
  version "0.10.1"

  on_arm do
    sha256 "8a0bcc2027f2c3ae28ba533ec52398ced3dcfe47ee6e1207b758bb4e553fa161"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-arm64-mac.dmg"
  end
  on_intel do
    sha256 "67a720ce0840a23d3720cd04e1664ff1045a3235b6c02534673dc60f3502b2a1"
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
