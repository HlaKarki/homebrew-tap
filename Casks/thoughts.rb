cask "thoughts" do
  version "1.1.1"
  sha256 "103396f08fa5ac260707f62cd71eef482032e0c32902c69d00afe88c91a2f3db"

  url "https://github.com/HlaKarki/thoughts/releases/download/v#{version}/Thoughts-#{version}.zip"
  name "Thoughts"
  desc "Scratchpad that saves text and screenshots as Markdown"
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
