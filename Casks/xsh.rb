cask "xsh" do
  version "0.1.11"
  sha256 "54658f515cf38a7e7223d117625dce9d82d51c38f5b9f02444373d9dbc35555e"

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
