cask "widgets" do
  version "2.1.7"
  sha256 "851fe9c78d0117ee19784d40f64f906c4ea7aedca7e57a3bb55be81e0599e2b9"

  url "https://github.com/its-ash/homebrew-tap/releases/download/widgets-v#{version}/Widgets-#{version}-macos.zip"
  name "Widgets"
  desc "Bento desktop widgets, sticky notes with AI, local AI router, and tools"
  homepage "https://tap.itsash.in/widgets/"

  livecheck do
    url "https://github.com/its-ash/homebrew-tap/releases"
    regex(/^widgets-v(\d+(?:\.\d+)+)$/i)
  end

  depends_on macos: :sequoia

  app "Widgets.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Widgets.app"]
  end

  zap trash: [
    "~/Library/Application Support/MyMac",
    "~/Library/Caches/in.itsash.mymac",
    "~/Library/HTTPStorages/in.itsash.mymac",
    "~/Library/Preferences/in.itsash.mymac.plist",
    "~/Library/Saved Application State/in.itsash.mymac.savedState",
  ]
end
