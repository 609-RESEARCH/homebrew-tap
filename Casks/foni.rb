cask "foni" do
  version "0.1.0"
  sha256 "00753bc0ac1ab3f73573e9e17a2adeb84a558761b346bb64195bd2f88d506243"

  url "https://github.com/609-RESEARCH/foni/releases/download/v#{version}/foni.dmg"
  name "foni"
  desc "Private dictation that runs entirely on your Mac"
  homepage "https://github.com/609-RESEARCH/foni"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: ">= :tahoe"

  app "foni.app"

  uninstall quit: "app.foni.dictation"

  # The speech model in ~/Library/Application Support/FluidAudio is left in place:
  # other apps built on the same engine may share it. See the README to remove it.
  zap trash: [
    "~/Library/Caches/app.foni.dictation",
    "~/Library/HTTPStorages/app.foni.dictation",
    "~/Library/Preferences/app.foni.dictation.plist",
  ]

  caveats <<~EOS
    foni isn't notarized yet. On first launch, approve it in
    System Settings > Privacy & Security > Open Anyway.
  EOS
end
