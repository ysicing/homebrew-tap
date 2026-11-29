cask "51code" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.1"
  sha256 arm:   "f253b7840324601af118847f4771bc0bbd92dbc9d88c7c8306aa7d8e804438a6",
         intel: "0ee5e02e6cf3a486d69a426dd5b7a5cdc78298c1c2b5ed7d5733625f02ad5f1f"

  url "https://c.ysicing.net/oss/apps/macOS/51code/51code-#{version}-#{arch}.dmg"
  name "51Code"
  desc "Lightweight native Git client"
  homepage "https://github.com/ysicing/51code"

  livecheck do
    url "https://c.ysicing.net/oss/apps/macOS/51code/update-darwin-arm64.json"
    strategy :json do |json|
      json["version"]
    end
  end

  auto_updates true
  depends_on macos: :monterey

  app "51Code.app"

  uninstall quit: "com.ysicing.xsourcetree"
end
