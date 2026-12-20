cask "cross-clipboard" do
  version "1.1.5"
  sha256 "cf4e1c20045324d0bcbf5129dfc89895b96c2c9b2538c127dde4278ba548c703"

  url "https://github.com/chungxon/cross-clipboard-release/releases/download/v#{version}/Cross-Clipboard-#{version}-macos-universal.zip"
  name "Cross Clipboard"
  desc "End-to-end encrypted clipboard sync between devices"
  homepage "https://crossclipboard.chungxon.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :monterey

  app "Cross Clipboard.app"

  uninstall quit: "dev.chungxon.crossclipboard"

  zap trash: [
    "~/Library/Application Scripts/dev.chungxon.crossclipboard",
    "~/Library/Containers/dev.chungxon.crossclipboard",
  ]
end
