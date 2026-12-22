cask "keybox" do
  version "1.2.2"
  sha256 "67b50c2e35890a0d09addd01baae5f1a18634b8f316b079797b1cd19adf81541"

  url "https://github.com/isdou/keybox/releases/download/v#{version}/Keybox-v#{version}-macos-universal.dmg",
      verified: "github.com/isdou/keybox/"
  name "Keybox"
  desc "Menu bar vault for LLM API keys, live balances, and SSH servers"
  homepage "https://isdou.github.io/keybox/"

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
