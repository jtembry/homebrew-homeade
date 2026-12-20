cask "homeade" do
  version "0.5.131"
  sha256 "bf051e66a3184a00c5c1ba37bfacd15370abe6417d6a5498d5a44727a77e2cca"

  url "https://downloads.embry.dev/HomeADE-#{version}.dmg"
  name "HomeADE"
  desc "Runs Claude and Grok on your Mac for the FieldADE app on your phone"
  homepage "https://embry.dev"

  depends_on macos: :sonoma

  app "HomeADE.app"

  zap trash: [
    "~/Library/Application Support/Field Agent Home Base",
    "~/Library/Preferences/dev.embry.FieldAgents.mac.plist",
  ]
end
