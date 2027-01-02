cask "pengki" do
  version "0.15.1"
  sha256 "b26e911dad4ffb5a432f5ed6d36e9a364de9f2eeb63cfdb6eb551c1c2a99aadb"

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
