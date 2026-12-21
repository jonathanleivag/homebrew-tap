cask "dimg" do
  arch arm: "arm64", intel: "x64"

  version "0.8.4"
  sha256 arm:   "32efdbd1d2306f6ed38cee1eb7b3163f5941e4ab8c7584c7b80fdafa876b2883",
         intel: "39337a92079c2e8abadb8187979b5d8dd0fd3aa204d6ee06ea5f9ac2670eb05c"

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
