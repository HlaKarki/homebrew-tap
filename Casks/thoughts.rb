cask "thoughts" do
  version "1.1.0"
  sha256 "3db4b564df09acd33e70febcfea13bd301bdd01092066bef5b764a3a0d6fa27c"

  url "https://github.com/HlaKarki/thoughts/releases/download/v#{version}/Thoughts-#{version}.zip"
  name "Thoughts"
  desc "Save text and screenshots from any app as Markdown files"
  homepage "https://thoughts.hla.dev/"

  auto_updates true
  depends_on macos: :sequoia

  app "Thoughts.app"
  binary "#{appdir}/Thoughts.app/Contents/Helpers/thoughts"

  zap trash: [
    "~/Library/Application Support/Thoughts",
    "~/Library/Caches/dev.hla.thoughts",
    "~/Library/Containers/dev.hla.thoughts.share",
    "~/Library/Group Containers/*.dev.hla.thoughts",
    "~/Library/HTTPStorages/dev.hla.thoughts",
    "~/Library/Preferences/dev.hla.thoughts.plist",
  ]
end
