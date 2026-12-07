cask "foni" do
  version "0.2.1"
  sha256 "cc9ac0ddd22141b2db55bc7e92b3cff5bc506b520331ea11157afccfea3ac526"

  url "https://github.com/609-RESEARCH/foni/releases/download/v#{version}/foni.dmg"
  name "foni"
  desc "Private dictation that runs entirely on device"
  homepage "https://github.com/609-RESEARCH/foni"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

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
