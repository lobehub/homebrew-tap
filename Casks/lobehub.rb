cask "lobehub" do
  arch arm: "arm64", intel: "x64"

  version "2.3.7"
  sha256 arm:   "40b58eab53fad641c90653a6fca1a7f15755dffc15c892c0a463b4a7588215af",
         intel: "1d6ce88bb00f263cc9cee820a9ea42991a787d3c321b9811ba969bc4e3ead7a0"

  url "https://github.com/lobehub/lobehub/releases/download/v#{version}/LobeHub-#{version}-#{arch}.dmg"
  name "LobeHub"
  desc "Desktop client for LobeHub super-agents"
  homepage "https://lobehub.com/"

  livecheck do
    url "https://github.com/lobehub/lobehub/releases/latest"
    strategy :github_latest
  end

  auto_updates true
  conflicts_with cask: "lobehub@canary"
  depends_on macos: :ventura

  app "LobeHub.app"

  zap trash: [
    "~/Library/Application Support/com.lobehub.lobehub-desktop",
    "~/Library/Application Support/LobeHub",
    "~/Library/Caches/com.lobehub.lobehub-desktop",
    "~/Library/Caches/LobeHub",
    "~/Library/HTTPStorages/com.lobehub.lobehub-desktop",
    "~/Library/HTTPStorages/com.lobehub.lobehub-desktop.binarycookies",
    "~/Library/Logs/LobeHub",
    "~/Library/Preferences/com.lobehub.lobehub-desktop.plist",
    "~/Library/Saved Application State/com.lobehub.lobehub-desktop.savedState",
    "~/Library/WebKit/com.lobehub.lobehub-desktop",
  ]
end
