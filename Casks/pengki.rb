cask "pengki" do
  version "0.15.0"
  sha256 "d48b2ac94a43f06dc4728822416b8089ff5f4c58e51831a93940dfd3c070fc0f"

  url "https://github.com/JaviLorbada/pengki/releases/download/v#{version}/Pengki-#{version}.zip"
  name "Pengki"
  desc "Shows how much space developer caches take up, and cleans them"
  homepage "https://github.com/JaviLorbada/pengki"

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Pengki.app"
  # The app carries the command line tool, so the two always have the same version.
  binary "#{appdir}/Pengki.app/Contents/Helpers/pengki"

  # The bundle id keeps the name the app had before 0.10.0.
  zap trash: [
    "~/Library/Application Support/Pengki",
    "~/Library/Caches/com.javilorbada.devsweep",
    "~/Library/HTTPStorages/com.javilorbada.devsweep",
    "~/Library/HTTPStorages/com.javilorbada.devsweep.binarycookies",
    "~/Library/Preferences/com.javilorbada.devsweep.plist",
  ]
end
