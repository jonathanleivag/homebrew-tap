cask "dimg" do
  version "0.4.2"
  sha256 "27dd8194517bb3fe088fcf6cafaa54be9f9e18b38d5f5501afc85199bf7e4b13"

  # The source lives in a private repository; installers are published from this public one.
  url "https://github.com/jonathanleivag/dimg-releases/releases/download/v#{version}/dimg-#{version}-arm64.dmg"
  name "dimg"
  desc "Docker image builder with Docker Hub repository lookup and branch_hash tags"
  homepage "https://github.com/jonathanleivag/dimg-releases"

  depends_on arch: :arm64
  depends_on macos: :ventura

  app "dimg.app"

  # The app is not signed with an Apple Developer ID, so Gatekeeper would block it on first launch.
  postflight_steps do
    run "/usr/bin/xattr",
        args:         ["-dr", "com.apple.quarantine", "/Applications/dimg.app"],
        must_succeed: false
  end

  zap trash: [
    "~/Library/Application Support/dimg",
    "~/Library/Preferences/cl.jonathanleivag.dimg.plist",
    "~/Library/Saved Application State/cl.jonathanleivag.dimg.savedState",
  ]
end
