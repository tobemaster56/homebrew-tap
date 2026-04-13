cask "app-clone" do
  version "1.0.0"
  sha256 "7bd6aeaebdd4fb96e5c3401a6361d11cbfc97e6f53bcbc4e3b086680198d825b"

  url "https://github.com/tobemaster56/app-clone/releases/download/v#{version}/AppClone-#{version}.dmg"
  name "App Clone"
  desc "Clone any macOS app so multiple copies can run side-by-side"
  homepage "https://github.com/tobemaster56/app-clone"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: ">= :ventura"

  app "App Clone.app"

  zap trash: [
    "~/Library/Preferences/com.tobemaster56.app-clone.plist",
    "~/Library/Saved Application State/com.tobemaster56.app-clone.savedState",
  ]

  caveats <<~EOS
    App Clone is ad-hoc signed (no Apple Developer certificate). On first launch
    macOS may prompt that the developer cannot be verified. To allow it, either:

      1. Right-click the app in /Applications -> Open -> Open
      2. Or run:  xattr -cr "/Applications/App Clone.app"
  EOS
end
