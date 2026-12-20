cask "op-studio" do
  version "0.10.0"

  on_arm do
    sha256 "fb50c8159aa9360c0d53dcae2a31d827adc3a90d8bc1eff575f195659f0f896f"
    url "https://github.com/zseven-w/op-studio/releases/download/v#{version}/OpenPencil-#{version}-arm64-mac.dmg"
  end
  on_intel do
    sha256 "23cceaba7b186c3d58ecb48ace0537487804b2450bf0fa49da83d9af4749cee6"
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
