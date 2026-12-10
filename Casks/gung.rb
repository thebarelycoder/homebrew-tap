cask "gung" do
  version "0.1.0"
  sha256 "1a4c4976bf68f68fb82c1dbc1897fa2e3a031abd7537b8bac51add72afc05d7c"

  url "https://github.com/thebarelycoder/homebrew-tap/releases/download/gung-v#{version}/Gung-#{version}.zip"
  name "Gung"
  desc "Desktop blob that dances to whatever is playing"
  homepage "https://github.com/thebarelycoder/homebrew-tap"

  livecheck do
    url :url
    regex(/^gung-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # Built for Apple silicon only.
  depends_on arch: :arm64
  # Sonoma or later. The app needs 14.2, which Homebrew cannot say: its Info.plist holds
  # that line.
  depends_on macos: :sonoma

  app "Gung.app"

  zap trash: "~/Library/Preferences/com.barelycoder.gung.plist"
end
