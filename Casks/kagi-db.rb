cask "kagi-db" do
  version "0.18.0"
  sha256 "f435a52acd505ac115dc70a964d1f0e46327a602ca07b062d28325ed48eee156"

  url "https://github.com/apitamr/kagi/releases/download/v#{version}/kagi-#{version}.dmg"
  name "Kagi"
  desc "Database client for SQL, NoSQL, object storage and message brokers"
  homepage "https://kagidb.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on arch: :arm64
  depends_on macos: :ventura

  app "Kagi.app"

  uninstall quit: "dev.kagi"

  zap trash: [
    "~/Library/Application Support/kagi",
    "~/Library/Caches/kagi",
    "~/Library/Preferences/dev.kagi.plist",
  ]
end
