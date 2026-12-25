cask "clientry" do
  version "1.6"
  sha256 "b2215dddcfc1aaf28ee1f07100a7e9855c6c69b587c76bdf2776aa38adc957c8"

  url "https://clientry.dmalson.com/releases/Clientry-#{version}.zip"
  name "Clientry"
  desc "Project management for freelancers and solo professionals"
  homepage "https://clientry.dmalson.com/"

  depends_on macos: :sonoma

  # ~/Applications unless --appdir is passed or set in HOMEBREW_CASK_OPTS: no admin
  # password needed. An explicit --appdir sticks on reinstall.
  appdir_chosen = @cask.config.explicit.key?(:appdir) || @cask.config.env.key?(:appdir)
  app_root = appdir_chosen ? appdir : "#{Dir.home}/Applications"
  app "Clientry.app", target: "#{app_root}/Clientry.app"

  zap trash: "~/Library/Preferences/com.clientry.app.plist"
end
