cask "nodio" do
  version "1.8.3"
  sha256 "340f408bae49bc0e27ba28a369c3c418f2ab3c8478ca4fe85aac7235126cfae9"

  url "https://github.com/its-ash/homebrew-tap/releases/download/nodio-v#{version}/Nodio-#{version}-macos.dmg"
  name "Nodio"
  desc "Local voice-to-text dictation app"
  homepage "https://tap.itsash.in/nodio/"

  livecheck do
    url "https://github.com/its-ash/homebrew-tap/releases"
    regex(/^nodio-v(\d+(?:\.\d+)+)$/i)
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
