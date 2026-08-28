cask "all-the-ports" do
  version "1.0.0"
  sha256 "dac08eeb1b2772495884456298247f4a92dcb70fd5401b53f438942ccf772034"

  url "https://github.com/Kabba/all-the-ports/releases/download/v#{version}/all-the-ports-#{version}.zip"
  name "all the ports"
  desc "Menu-bar tool to view listening TCP ports and kill their processes"
  homepage "https://github.com/Kabba/all-the-ports"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "all the ports.app"

  zap trash: [
    "~/Library/Preferences/com.kabba.all-the-ports.plist",
  ]
end
