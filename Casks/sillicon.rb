cask "sillicon" do
  version "0.1.0"
  sha256 :no_check

  url "https://github.com/MakeDieOrz/Sillicon/releases/download/v#{version}/Sillicon_v#{version}.dmg"
  name "Sillicon"
  desc "Seamless remote macOS desktop windows with zero-copy GPU streaming"
  homepage "https://github.com/MakeDieOrz/Sillicon"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :sonoma"

  app "Sillicon.app"
  binary "#{appdir}/Sillicon.app/Contents/MacOS/sillicon-cli"

  zap trash: [
    "~/Library/Application Support/Sillicon",
    "~/Library/Application Support/sillicon",
    "~/Library/Caches/app.makedie.Sillicon",
    "~/Library/Caches/io.github.makedieorz.sillicon",
    "~/Library/Logs/Sillicon",
    "~/Library/Preferences/app.makedie.Sillicon.plist",
    "~/Library/Preferences/io.github.makedieorz.sillicon.plist",
    "~/Library/Saved Application State/app.makedie.Sillicon.savedState",
    "~/Library/Saved Application State/io.github.makedieorz.sillicon.savedState",
  ]

  caveats <<~EOS
    Sillicon releases are ad-hoc signed rather than Apple notarized.
    If macOS flags Sillicon on first launch, run:
      xattr -cr /Applications/Sillicon.app
  EOS
end
