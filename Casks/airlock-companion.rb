cask "airlock-companion" do
  version "0.2.18"
  sha256 "f7a412d644912a913abda82a51b1d5e4b9d72fe702bbb869fa307b59ab920291"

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
