cask "cross-clipboard" do
  version "1.1.4"
  sha256 "1339c937acfa21c3c25635cb936cdcd6156c72dbd2028e52739b661da5898ebf"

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
