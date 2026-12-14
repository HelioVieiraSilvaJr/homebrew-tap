cask "infinitypes" do
  version "0.1.2"
  sha256 "0fe843936233273538b8672c123c07253b9ff0334402c17f4035079bf49d28e3"

  url "https://github.com/HelioVieiraSilvaJr/InfiniTypes/releases/download/v#{version}/InfiniTypes-macos-#{version}.dmg"
  name "InfiniTypes"
  desc "Ditado que transforma a fala em prompts para IAs de codificação"
  homepage "https://github.com/HelioVieiraSilvaJr/InfiniTypes"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "InfiniTypes.app"

  uninstall quit: "com.infinidim.InfiniTypes"

  zap trash: [
    "~/Library/Application Support/InfiniTypes",
    "~/Library/Caches/com.infinidim.InfiniTypes",
    "~/Library/HTTPStorages/com.infinidim.InfiniTypes",
    "~/Library/Preferences/com.infinidim.InfiniTypes.plist",
  ]
end
