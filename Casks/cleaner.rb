cask "cleaner" do
  version "0.2.5"
  sha256 "b176fca6805de452b7745a79ccb7853af4fce12668fa2ec3ace933a16bfd62ba"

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
