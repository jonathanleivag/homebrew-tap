cask "dimg" do
  arch arm: "arm64", intel: "x64"

  version "0.7.0"
  sha256 arm:   "94f1d2265582a0a54d994d09d7973a2e7763dd1f4e98d235c0b509a928702f05",
         intel: "909f37d16d8dbbda515f77dfaeb669154aa7e342da7ae46e544d991d7a1a4bd1"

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
