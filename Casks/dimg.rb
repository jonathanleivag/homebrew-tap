cask "dimg" do
  arch arm: "arm64", intel: "x64"

  version "0.8.5"
  sha256 arm:   "264df71cdc6cc8c69393515ab7e282d072c04fa5c7e663299d1666591432843b",
         intel: "1f2e7e7e4017861ddd2710d9cf3b05068d3b5e6d99941f2d9e903db9a4c8c4a0"

  # The source lives in a private repository; installers are published from this public one.
  url "https://github.com/jonathanleivag/dimg-releases/releases/download/v#{version}/dimg-#{version}-#{arch}.dmg"
  name "dimg"
  desc "Docker image builder with Docker Hub repository lookup and branch_hash tags"
  homepage "https://github.com/jonathanleivag/dimg-releases"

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
