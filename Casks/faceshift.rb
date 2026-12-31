cask "faceshift" do
  version "0.1.0"
  sha256 "d6c080898d3852da3664b41a9cee4d708bd3bc9c1156b283af2b8d6f74e476ca"

  url "https://github.com/its-ash/faceshift/releases/download/v#{version}/FaceShift-#{version}-macos.zip"
  name "FaceShift"
  desc "On-device real-time webcam and multi-face video face swapping with Metal, Syphon and CoreML"
  homepage "https://tap.itsash.in/faceshift/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "FaceShift.app"
  binary "#{appdir}/FaceShift.app/Contents/MacOS/faceshift-cli"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/FaceShift.app"]
  end

  zap trash: [
    "~/Library/Application Support/FaceShift",
    "~/Library/Caches/dev.faceshift.app",
    "~/Library/Preferences/dev.faceshift.app.plist",
    "~/Library/Saved Application State/dev.faceshift.app.savedState",
  ]
end
