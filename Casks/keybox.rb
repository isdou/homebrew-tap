cask "keybox" do
  version "1.4.1"
  sha256 "bef5a4929161fe83093d42fc80dd4805b27dbf4888fc82fb709d983c14bb4853"

  url "https://github.com/isdou/keybox/releases/download/v#{version}/Keybox-v#{version}-macos-universal.dmg",
      verified: "github.com/isdou/keybox/"
  name "Keybox"
  desc "Menu bar vault for LLM API keys, live balances, SSH servers, and 2FA recovery codes"
  homepage "https://keybox.isdou.app/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :big_sur"

  app "Keybox.app"

  zap trash: [
    "~/Library/Application Support/Keybox",
    "~/Library/LaunchAgents/com.isdou.keybox.plist",
    "~/Library/Preferences/com.isdou.keybox.plist",
  ]
end
