cask "recovra" do
  version "0.1.0"
  sha256 "e9119f4bf444a5e6e7311c9858a972d81f642f917ea66daf68ba63a980fae4b2"

  url "https://github.com/its-ash/recovra/releases/download/v#{version}/Recovra-#{version}-macos.zip"
  name "Recovra"
  desc "Read-only Android ADB forensic recovery, signature inspection and media triage"
  homepage "https://tap.itsash.in/recovra/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sequoia

  app "Recovra.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Recovra.app"]
  end

  zap trash: [
    "~/Library/Application Support/Recovra",
    "~/Library/Caches/in.itsash.recovra",
    "~/Library/Preferences/in.itsash.recovra.plist",
    "~/Library/Saved Application State/in.itsash.recovra.savedState",
  ]
end
