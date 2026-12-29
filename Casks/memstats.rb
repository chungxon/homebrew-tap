cask "memstats" do
  version "1.4.0"
  sha256 "90fba2ac67bd858bad86f8c743c4108b8e9927982a856be3ab65456ff231b277"

  url "https://github.com/sown-oss/MemStats/releases/download/v#{version}/MemStats-#{version}.zip",
      verified: "github.com/sown-oss/MemStats/"
  name "MemStats"
  desc "Menu bar RAM monitor that splits memory by user, app and process"
  homepage "https://memstats.chungxon.dev/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :sonoma

  app "MemStats.app"

  uninstall quit: "com.chungxon.MemStats"

  zap trash: "~/Library/Preferences/com.chungxon.MemStats.plist"
end
