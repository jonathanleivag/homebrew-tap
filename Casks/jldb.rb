cask "jldb" do
  version "0.3.3"
  sha256 "67b164f6d3392d623e2b19132bdd1172d31f114c46f35c5025197638d1d8043b"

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
