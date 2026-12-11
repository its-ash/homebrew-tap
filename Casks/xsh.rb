cask "xsh" do
  version "0.1.10"
  sha256 "29332d52215a1e4a57a9cbdeff314a3f310f3a7f0773ca43a88b8b7e60358735"

  url "https://github.com/its-ash/xsh/releases/download/v#{version}/xsh-v#{version}-aarch64-apple-darwin.dmg"
  name "xsh"
  desc "AI-native terminal app and shell"
  homepage "https://tap.itsash.in/xsh/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "xsh.app"
  binary "#{appdir}/xsh.app/Contents/MacOS/xsh"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/xsh.app"]
  end

  zap trash: [
    "~/Library/Application Support/xsh",
    "~/Library/Caches/com.its-ash.xsh",
    "~/Library/HTTPStorages/com.its-ash.xsh",
    "~/Library/Preferences/com.its-ash.xsh.plist",
    "~/Library/Saved Application State/com.its-ash.xsh.savedState",
  ]
end
