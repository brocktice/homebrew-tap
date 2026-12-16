cask "padside" do
  version "0.5.0"
  sha256 "7535984826237d9c5e5536d17f72939f06aded8af1791f930d94fbbe8d8afb25"

  url "https://github.com/brocktice/padside/releases/download/v#{version}/PadSide-#{version}.zip"
  name "PadSide"
  desc "Choose which side your Sidecar iPad is on"
  homepage "https://github.com/brocktice/padside"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "PadSide.app"

  uninstall quit: "com.anfani.padside"

  zap trash: [
    "~/Library/Application Scripts/com.anfani.padside",
    "~/Library/Containers/com.anfani.padside",
  ]
end
