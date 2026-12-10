cask "lobehub" do
  arch arm: "arm64", intel: "x64"

  version "2.3.9"
  sha256 arm:   "64186604603253e1082da1ff3ceb22fd2efcf1275afb7cfb3a3680004c328cd3",
         intel: "956b3815d01431b5dfac7231053813a9780785c414668d4ee94dbc6738dd2d10"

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
