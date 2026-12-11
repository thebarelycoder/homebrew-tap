cask "gung" do
  version "0.1.1"
  sha256 "463374364d24df55a177e9385b0872df264689a361fb3e4814c651c10e14aaac"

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
