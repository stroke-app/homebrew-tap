cask "stroke" do
  arch arm: "aarch64", intel: "x64"

  version "3.11.1"

  on_arm do
    sha256 "618cd0021e4ef42e3511faf3b62a560e9a996a50eb9862d7056d997a76d7fab6"
  end
  on_intel do
    sha256 "4085c4196d522fbbd9a766bb1cba9227b0ef7df38621e2b48b963d1f6cd56d75"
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
