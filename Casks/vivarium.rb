cask "vivarium" do
  version "0.1.0"
  sha256 "f9c6eee0e3803c09a043b6436c345ceaad77d6b4fa82c5a8577546b72400c3a4"

  url "https://github.com/MarsGotta/vivarium/releases/download/v#{version}/Vivarium-#{version}-arm64.zip"
  name "Vivarium"
  desc "Writing app with an AI editorial team that keeps works as Markdown files"
  homepage "https://github.com/MarsGotta/vivarium"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

  app "Vivarium.app"

  # What the app keeps for itself on this Mac. The author's works are in the folder they chose, and are never touched.
  zap trash: [
    "~/Library/Application Support/app.vivarium.desktop",
    "~/Library/Caches/app.vivarium.desktop",
    "~/Library/Preferences/app.vivarium.desktop.plist",
    "~/Library/Saved Application State/app.vivarium.desktop.savedState",
    "~/Library/WebKit/app.vivarium.desktop",
  ]
end
