cask "macover" do
  version "1.2.3"
  sha256 "bd0b7b09a769ed5be75df55d6caf42243a1f8f872ad2bc71679646fa03c83ccc"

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

  postflight do
    app_path = "#{appdir}/MacOver.app"
    cli = "#{app_path}/Contents/MacOS/macover-cli"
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
