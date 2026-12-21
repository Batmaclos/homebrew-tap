
cask "amnezia-client" do
  version "2.5.0"
  sha256 "2044f1237049bc1a39c66ae1976883bb58d7da99a9f4deef20b98ff82376c82b"

  url "https://github.com/amnezia-vpn/amnezia-client/releases/download/#{version}/AmneziaVPN_#{version}_macos_x64.pkg"
  name "Amnezia VPN"
  desc "Open-source VPN client"
  homepage "https://amnezia.org/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :ventura

  pkg "AmneziaVPN_#{version}_macos_x64.pkg"

  uninstall pkgutil: "org.amnezia.*"

  zap trash: [
    "~/Library/Application Support/Amnezia",
    "~/Library/Preferences/org.amnezia.*",
    "~/Library/Saved Application State/org.amnezia.*",
  ]
end
