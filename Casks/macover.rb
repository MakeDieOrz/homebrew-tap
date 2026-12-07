cask "macover" do
  version "1.2.2"
  sha256 "ffb00151e3af5da4262421f4e12be62d3595cb348eb86d6467362e2ec9742966"

  url "https://github.com/MakeDieOrz/MacOver/releases/download/v#{version}/MacOver_v#{version}.dmg"
  name "MacOver"
  desc "Run iOS apps and games on Apple Silicon Macs with dual-engine isolation"
  homepage "https://github.com/MakeDieOrz/MacOver"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :tahoe
  depends_on arch: :arm64

  app "MacOver.app"
  binary "#{appdir}/MacOver.app/Contents/MacOS/macover-cli", target: "macover"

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
