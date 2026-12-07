cask "macover" do
  version "1.2.1"
  sha256 "01a3b811b17a248cd97e23d0c9c9a67c65377b0341f43dc3978a08ccaa23d471"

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
