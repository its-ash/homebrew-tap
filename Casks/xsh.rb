cask "xsh" do
  version "0.1.12"
  sha256 "662ef642f6a8d40e5016e3a88efa1981d75715121398c0ddd2f6888b86cefcc4"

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
