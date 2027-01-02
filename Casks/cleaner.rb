cask "cleaner" do
  version "0.2.4"
  sha256 "786c7854fb6709c50c7d244f6bca6fa331906c76b98b74beea4b2bf0f373e6a1"

  url "https://github.com/its-ash/cleaner/releases/download/v#{version}/Cleaner-#{version}-macos.zip"
  name "Cleaner"
  desc "Find and delete build artifacts, dependency folders and caches"
  homepage "https://tap.itsash.in/cleaner/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "Cleaner.app"

  postflight_steps do
    run "/usr/bin/xattr", args: ["-cr", "{{appdir}}/Cleaner.app"]
  end

  zap trash: [
    "~/Library/Application Support/Cleaner",
    "~/Library/Caches/dev.cleaner.app",
    "~/Library/HTTPStorages/dev.cleaner.app",
    "~/Library/Preferences/dev.cleaner.app.plist",
    "~/Library/Saved Application State/dev.cleaner.app.savedState",
  ]
end
