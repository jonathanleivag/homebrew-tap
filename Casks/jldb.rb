cask "jldb" do
  version "0.2.41"
  sha256 "66d90958c1e547895ccb012f051c297e4a4c134e3675f569d4756c7ec54feb3d"

  # The source lives in a private repository; installers are published from this public one.
  url "https://github.com/jonathanleivag/jldb-releases/releases/download/v#{version}/JLDB-#{version}-arm64.dmg"
  name "JLDB"
  desc "Database client with environment folders and production write protection"
  homepage "https://github.com/jonathanleivag/jldb-releases"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "JLDB.app"

  # The app is not signed with an Apple Developer ID, so Gatekeeper would block it on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "/Applications/JLDB.app"],
        must_succeed: false
  end

  caveats <<~EOS
    To install the optional JLDB plugin in Orca Desktop, run:
      orca plugin install "#{appdir}/JLDB.app/Contents/Resources/orca-plugin" --json
    Review the requested access in Orca before approving. Open + > JLDB.
  EOS

  zap trash: [
    "~/Library/Application Support/jldb",
    "~/Library/Application Support/JLDB",
    "~/Library/Preferences/cl.jonathanleivag.jldb.plist",
    "~/Library/Saved Application State/cl.jonathanleivag.jldb.savedState",
  ]
end
