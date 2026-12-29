cask "airlock-companion" do
  version "0.2.20"
  sha256 "5ac9bbf08ee368918ae33aaea00c7d278fe4c667e1cfc2aad83f8861f7c05a38"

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
