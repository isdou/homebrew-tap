cask "keybox" do
  version "1.4.0"
  sha256 "8031d2afd095b8b62a4a4cc2baf9b352c8f4668176eca0cc5933cd62873f524d"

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
