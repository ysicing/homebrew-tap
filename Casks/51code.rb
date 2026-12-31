cask "51code" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.3"
  sha256 arm:   "2884fc34a9358435b2ce335f6406112a1b91cdfe7d6add3e4ef9bc9b8d95bf50",
         intel: "246f2431ff36208bba70c91549ac28e83a02608c20d5393cfedf837ca00f783c"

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
