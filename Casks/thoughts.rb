cask "thoughts" do
  version "1.2.0"
  sha256 "ccef034c63981b9f8c298312bd50e56e26e7425217849348bb5d7ae5843b28b8"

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
