cask "trek" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.75"
  sha256 arm:   "c5d1dbfa7142771911bd0f41c7fe9a7f6f77a11e8c2f864d523a6e42ca8f01df",
         intel: "6fffbdfa89c420afa9595e0a2f396eb64e5b9378e6e52f7144a658a68022b1bb"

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
