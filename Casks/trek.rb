cask "trek" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.77"
  sha256 arm:   "06c479689ae207e372e2f780c392ffe493330a6f105a992dbc7c29fe94b67e5b",
         intel: "96c9541ac9f8ac628878b3a02c8ca562645330ab6982ec3f9b844327619a8787"

  url "https://github.com/dokyit/Trek/releases/download/v#{version}/Trek-#{version}-darwin-#{arch}.dmg",
      verified: "github.com/dokyit/Trek/"
  name "Trek"
  desc "Run and watch coding agents side by side"
  homepage "https://trekdesktop.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :ventura

  app "Trek.app"

  zap trash: [
    "~/Library/Application Support/dev.trek.Trek",
    "~/Library/Caches/dev.trek.Trek",
    "~/Library/HTTPStorages/dev.trek.Trek.binarycookies",
    "~/Library/Logs/Trek",
    "~/Library/Preferences/dev.trek.Trek.plist",
    "~/Library/Saved Application State/dev.trek.Trek.savedState",
    "~/Library/WebKit/dev.trek.Trek",
  ]

  caveats <<~EOS
    Trek is code-signed but not yet notarized by Apple, so macOS blocks its
    first launch. Open it once, then choose System Settings > Privacy & Security
    > Open Anyway. Or clear the quarantine flag before the first launch:
      xattr -dr com.apple.quarantine #{appdir}/Trek.app

    Trek updates itself; `brew upgrade --cask --greedy trek` also updates it.
  EOS
end
