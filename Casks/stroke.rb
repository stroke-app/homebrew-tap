cask "stroke" do
  arch arm: "aarch64", intel: "x64"

  version "3.11.3"

  on_arm do
    sha256 "667b5bbf2ce374f8cf84b3226080f15bb72388c5758722092f86696ec493d9d7"
  end
  on_intel do
    sha256 "2813134900bd7416fae78b3927aa932fd3f3ffa4652f85837fbbd12f50dbb092"
  end

  url "https://github.com/stroke-app/stroke/releases/download/v#{version}/stroke_#{version}_#{arch}.dmg"
  name "Stroke"
  desc "Free, open source database client for PostgreSQL, MySQL, SQLite, MongoDB and Redis"
  homepage "https://github.com/stroke-app/stroke"

  app "Stroke.app"

  # Stroke is ad-hoc signed (no paid Apple Developer cert), so strip the
  # quarantine flag Homebrew applies on download. Without this, Gatekeeper
  # shows "Stroke is damaged and can't be opened."
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{appdir}/Stroke.app"]
  end

  zap trash: [
    "~/Library/Application Support/com.broisnischal.stroke",
    "~/Library/Caches/com.broisnischal.stroke",
    "~/Library/Preferences/com.broisnischal.stroke.plist",
    "~/Library/Saved Application State/com.broisnischal.stroke.savedState",
  ]
end
