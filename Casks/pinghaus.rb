cask "pinghaus" do
  version "1.4.0"
  sha256 "6ba1e62a381344dcb990e867ace2ea2d22e005062c4af6d3f6fdb7b3c0f61447"

  url "https://pinghaus.dmalson.com/releases/Pinghaus-#{version}.zip"
  name "Pinghaus"
  desc "Self-hosted push notifications compatible with the Pushover API"
  homepage "https://pinghaus.dmalson.com/"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Pinghaus.app"

  # Clear a manual / non-cask install so brew can land (same .app path).
  preflight_steps do
    remove "/Applications/Pinghaus.app", recursive: true, sudo: :if_needed
  end

  zap trash: [
    "~/Library/Application Support/Pinghaus",
    "~/Library/Caches/com.dmalson.pushclient",
    "~/Library/Preferences/com.dmalson.pushclient.plist",
  ]
end
