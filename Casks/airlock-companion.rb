cask "airlock-companion" do
  version "0.2.19"
  sha256 "e928a7abe2ebe429c5521aef8e71960602236097b661f0312a5663935e8a1e99"

  url "https://github.com/airlock-dev/airlock/releases/download/companion-v#{version}/AirlockCompanion.zip",
      verified: "github.com/airlock-dev/airlock/"
  name "Airlock Companion"
  desc "macOS menu bar companion for Airlock HITL approvals"
  homepage "https://airlock.bot"

  depends_on macos: :sonoma
  # The release binary is built on an arm64 runner and is not universal.
  depends_on arch: :arm64

  app "AirlockCompanion.app"

  zap trash: [
    "~/Library/Preferences/bot.airlock.companion.plist",
  ]
end
