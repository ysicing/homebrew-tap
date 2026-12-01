cask "51code" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.2"
  sha256 arm:   "89de32cf80c3380280a333a80b94f1a1e606ea28b842123b276ba2248348b9a0",
         intel: "5ec1254ede150168ef584119f1cc07a3fea29e23a3448f5d931246cce0bd13c3"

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
