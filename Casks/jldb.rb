cask "jldb" do
  version "0.3.4"
  sha256 "b42f23729c9613f55d9159be8a5d5704e6dd3a88db7c35eb95fdd7e63a4eb51b"

  # The source lives in a private repository; installers are published from this public one.
  url "https://github.com/jonathanleivag/jldb-releases/releases/download/v#{version}/JLDB-#{version}-arm64.dmg"
  name "JLDB"
  desc "Database client with environment folders and production write protection"
  homepage "https://github.com/jonathanleivag/jldb-releases"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "JLDB.app"

  # The app is not signed with an Apple Developer ID, so Gatekeeper would block it on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "/Applications/JLDB.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/jldb",
    "~/Library/Application Support/JLDB",
    "~/Library/Preferences/cl.jonathanleivag.jldb.plist",
    "~/Library/Saved Application State/cl.jonathanleivag.jldb.savedState",
  ]

  caveats <<~EOS
    To install the optional JLDB plugin in Orca Desktop, run:
      orca plugin install "#{appdir}/JLDB.app/Contents/Resources/orca-plugin" --json
    Review the requested access in Orca before approving. Open + > JLDB.
  EOS
end
