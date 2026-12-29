cask "frame" do
  version "1.3.0"
  sha256 "dd75f32633455492f260c64325c95683f58c459a05aace1f9123108de68cc4bc"

  url "https://frame.dmalson.com/releases/Frame-#{version}.zip"
  name "Frame"
  desc "Keyboard and drag-to-snap window manager with per-display dead zones"
  homepage "https://frame.dmalson.com/"

  livecheck do
    url "https://frame.dmalson.com/releases/appcast.xml"
    strategy :sparkle, &:short_version
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Frame.app"

  # Clear a manual / non-cask install so brew can land (same .app path).
  preflight_steps do
    remove "/Applications/Frame.app", recursive: true, sudo: :if_needed
  end

  zap trash: [
    "~/Library/Caches/com.dmalson.Frame",
    "~/Library/Preferences/com.dmalson.Frame.plist",
  ]
end
