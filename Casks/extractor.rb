cask "extractor" do
  version "0.1.7"
  sha256 "9f9919f22890d63a5400b7f496ef4f94a07880c7831f6562fc4c4d8481ebefc9"

  url "https://github.com/sooth/extractor-releases/releases/download/v#{version}/Extractor-#{version}.zip"
  name "Extractor"
  desc "Archive Outlook mail, Teams, and Webex chats locally"
  homepage "https://extractor.dmalson.com/"

  depends_on arch: :arm64
  depends_on macos: ">= :sonoma"

  app "Extractor.app"
  binary "#{appdir}/Extractor.app/Contents/MacOS/extractor"

  zap trash: "~/Library/Preferences/com.dmalson.Extractor.plist"

  caveats do
    <<~EOS
      Extractor is a CLI. After install:

        extractor login
        extractor whoami
        extractor mail --days 7
        extractor watch
        extractor webex --days 30
        extractor mcp

      Mail and chat archives stay in ~/Library/Application Support/MSExtractor/
      and are not removed by brew uninstall --zap.
    EOS
  end
end
