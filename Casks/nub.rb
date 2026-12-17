# This file is in two places: packaging/nub.rb in Nub's own repository, which is private, and
# Casks/nub.rb in the tap thebarelycoder/homebrew-tap, which also holds the releases.
# Change it in Nub's repository, where `make release` fills in the version and the sha256,
# and copy it to the tap. The steps are under "Releasing" in the README there.
cask "nub" do
  version "0.1.0"
  sha256 "7eb02c5c0275b45eb939926dec281e42f4d8c6d8aefaec25d0d3f6fdb877d9cb"

  url "https://github.com/thebarelycoder/homebrew-tap/releases/download/nub-v#{version}/Nub-#{version}.zip"
  name "Nub"
  desc "Dot on the edge of the screen that grows into a panel of controls"
  homepage "https://github.com/thebarelycoder/homebrew-tap"

  # The tap has the releases of other apps too.
  livecheck do
    url :url
    regex(/^nub-v?(\d+(?:\.\d+)+)$/i)
    strategy :github_releases
  end

  # Built for Apple silicon only.
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Nub.app"

  uninstall quit: "com.barelycoder.nub"

  zap trash: [
    "~/Library/Application Support/Nub",
    "~/Library/Caches/com.barelycoder.nub",
    "~/Library/HTTPStorages/com.barelycoder.nub",
    "~/Library/Preferences/com.barelycoder.nub.plist",
  ]
end
