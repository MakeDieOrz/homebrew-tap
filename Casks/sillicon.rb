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

  postflight do
    app_path = "#{appdir}/Sillicon.app"
    cli = "#{app_path}/Contents/MacOS/sillicon-cli"
    next unless File.executable?(cli)

    identities = system_command(
      "/usr/bin/security",
      args:         ["find-identity", "-v", "-p", "codesigning"],
      print_stderr: false,
      must_succeed: false,
    )
    has_local_signer = identities&.success? && identities.stdout.lines.any? do |line|
      !line.include?("CSSMERR_TP_") && line.match?(/"(MakeDieOrz|MacOver) Local Signer"/)
    end
    next unless has_local_signer

    system_command "/usr/bin/xattr", args: ["-cr", app_path], print_stderr: false, must_succeed: false
    system_command cli, args: ["local-sign", "apply", "--app", app_path, "--quiet"],
                   print_stderr: false, must_succeed: false
  end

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
