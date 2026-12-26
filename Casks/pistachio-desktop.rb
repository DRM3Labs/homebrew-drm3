# Homebrew Cask for Pistachio Desktop App
# brew tap drm3labs/drm3 && brew install --cask pistachio-desktop

cask "pistachio-desktop" do
  arch arm: "arm64", intel: "x86_64"

  version "1.1.0"
  sha256 arm:   "fc86e892545b6b67d2e9ce3387b9bcce670c48b944fd2aceaa413d5bf33e8ea7",
         intel: "dd04a927e4a28e8325eed933d63dbc190e530049dc192c7792430bbc688ba0e4"

  url "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/releases/download/v#{version}/Pistachio-v#{version}-macos-#{arch}.dmg",
      verified: "github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client/"
  name "Pistachio Desktop"
  desc "Pistachio Desktop: Morpheus-compatible P2P AI inference desktop app"
  homepage "https://github.com/DRM3Labs-OSS/pistachio-morpheus-ai-p2p-client"

  depends_on macos: ">= :catalina"

  app "Pistachio.app"

  preflight do
    # Remove quarantine from the DMG contents (unsigned community build)
    system_command "/usr/bin/xattr",
                   args: ["-cr", "#{staged_path}/Pistachio.app"]
  end

  postflight do
    ohai "Pistachio Desktop installed to /Applications"
    ohai "For the standalone CLI: brew install drm3labs/drm3/pistachio"
  end

  uninstall quit: "network.drm3.mor"

  zap trash: [
    "~/Library/Application Support/network.drm3.mor",
    "~/Library/Caches/network.drm3.mor",
    "~/Library/Preferences/network.drm3.mor.plist",
  ]
end
