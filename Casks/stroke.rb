cask "stroke" do
  arch arm: "aarch64", intel: "x64"

  version "3.11.2"

  on_arm do
    sha256 "a9437bce5ab1387a0736dbdbb371c3058196c76c9f66e86935f7b8757afbd2e2"
  end
  on_intel do
    sha256 "2366e2646cacae179d95617e087782d4df8efa54d0aa024713a2191ebf99e0d5"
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
