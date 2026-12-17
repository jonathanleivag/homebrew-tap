cask "dimg" do
  arch arm: "arm64", intel: "x64"

  version "0.8.1"
  sha256 arm:   "3dbe107904e90fede726056246d559aceb26ac37f270e8a6cfa91046b8b2eb3f",
         intel: "c94581e902fdc8d21dcee58423c375945e72305e27907ff647d1bdacc4fefe2e"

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
