cask "cross-clipboard" do
  version "1.1.3"
  sha256 "5f6fc62d465760cad2f4aad13dd01d1e3d7d7a6036284723043e190f25ec7b14"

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
