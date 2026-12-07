cask "nodio" do
  version "1.8.1"
  sha256 "c98a451f463dafac2c67176896c14f7875bca60376ef39ecf95fd1c4e71185db"

  url "https://github.com/its-ash/Nodio/releases/download/v#{version}/Nodio.dmg"
  name "Nodio"
  desc "Local voice-to-text dictation app"
  homepage "https://tap.itsash.in/nodio/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "Nodio.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Nodio.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.nodio.app",
    "~/Library/Caches/com.nodio.app",
    "~/Library/HTTPStorages/com.nodio.app",
    "~/Library/Logs/DiagnosticReports/Nodio-*.ips",
    "~/Library/Preferences/com.nodio.app.plist",
    "~/Library/Saved Application State/com.nodio.app.savedState",
  ]
end
