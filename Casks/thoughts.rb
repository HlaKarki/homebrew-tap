cask "thoughts" do
  version "1.3.0"
  sha256 "596d7cc308b0ca755734bd39b5532d8b653896bba9edb5eb3abbb2fa5ee905cb"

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
