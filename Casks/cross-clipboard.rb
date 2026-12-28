cask "cross-clipboard" do
  version "1.1.6"
  sha256 "9b66fc5b2ea6ac8f961cd504df75ff0ee966de0f936da127c4a253b123d05a7b"

  url "https://github.com/chungxon/cross-clipboard-release/releases/download/v#{version}/Cross-Clipboard-#{version}-macos-universal.zip"
  name "Cross Clipboard"
  desc "End-to-end encrypted clipboard sync between devices"
  homepage "https://crossclipboard.com/"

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
