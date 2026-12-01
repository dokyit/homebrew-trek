cask "trek" do
  arch arm: "aarch64", intel: "x86_64"

  version "0.4.74"
  sha256 arm:   "018499d9ed84cc4b863a508007d581b473c77e76061104cb32bf801e3d1c90b3",
         intel: "1420d9f6a79b5f98dccd8cb1954d6d2252bd65d2fad92a518d8ba2ce01774403"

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
