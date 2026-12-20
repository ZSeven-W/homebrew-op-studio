cask "op-studio" do
  version "0.9.4"

  on_arm do
    sha256 "02a79f6bce3d75cf53486ed199456952ab608a2f0031ab80b3c0349643549fe9"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-arm64-mac.dmg"
  end
  on_intel do
    sha256 "ed43b04372efcb4345ced9edef850553f7f6680d948fa01e690c82e1889cc179"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-x64-mac.dmg"
  end

  name "OP Studio"
  desc "Vector design, prototyping and 3D modelling tool"
  homepage "https://github.com/zseven-w/op-studio"

  app "OpenPencil.app", target: "OP Studio.app"

  zap trash: [
    "~/Library/Application Support/OpenPencil",
    "~/Library/Preferences/com.zseven-w.openpencil.plist",
    "~/Library/Preferences/dev.openpencil.app.plist",
    "~/Library/Caches/com.zseven-w.openpencil",
    "~/Library/Caches/dev.openpencil.app",
  ]
end
