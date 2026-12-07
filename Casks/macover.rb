cask "macover" do
  version "1.2.0"
  sha256 "f9f52f80a76ccd5a14c415f2aeb3d92948ba3deaa4c68c192ed2cc4be44daab3"

  url "https://github.com/MakeDieOrz/MacOver/releases/download/v#{version}/MacOver_v#{version}.dmg"
  name "MacOver"
  desc "Run iOS apps and games on Apple Silicon Macs with dual-engine isolation"
  homepage "https://github.com/MakeDieOrz/MacOver"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :tahoe"
  depends_on arch: :arm64

  app "MacOver.app"

  zap trash: [
    "~/Library/Application Support/MacOver",
    "~/Library/Caches/app.makedie.MacOver",
    "~/Library/Containers/app.makedie.MacOver",
    "~/Library/Logs/MacOver",
    "~/Library/Preferences/app.makedie.MacOver.plist",
    "~/Library/Saved Application State/app.makedie.MacOver.savedState",
  ]

  caveats <<~EOS
    MacOver releases are ad-hoc signed rather than Apple notarized.
    If macOS flags MacOver on first launch, run:
      xattr -cr /Applications/MacOver.app
  EOS
end
