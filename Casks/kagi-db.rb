cask "kagi-db" do
  version "0.18.1"
  sha256 "2c3fe1e4db1eb46b795c72cb0eded69dd52c4118c76338fe00dc9aa3f6079470"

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
