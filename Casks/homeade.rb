cask "homeade" do
  version "0.5.221"
  sha256 "96af0528406e68bb4d5e9df242f2fd566fa55787ba8ede42e904328ad5bd5bef"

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
