cask "vivarium" do
  version "0.2.1"
  sha256 "492f0c6f84922ec6826807a27cb030dd7b440a29d9bff2162af3c65108d4c0c2"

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
