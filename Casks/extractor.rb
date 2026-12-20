cask "extractor" do
  version "0.1.6"
  sha256 "8a226ad580ec639886fba466dcde85ea2766cd7caf3007914c74763ec84dc96e"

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
