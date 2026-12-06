# TilingBud's cask, kept up to date by its release workflow (github.com/christo-ph/tilingbud):
#   brew install --cask christo-ph/tap/tilingbud
cask "tilingbud" do
  version "1.1.0"
  sha256 "8837349ae6cf1725aef44f0a474af3e0093e9adbb3c830a9a18d9a3d6dda3ba4"

  url "https://github.com/christo-ph/tilingbud/releases/download/#{version}/TilingBud-#{version}.dmg"
  name "TilingBud"
  desc "Tiling window manager that works on the real Mission Control spaces"
  homepage "https://tilingbud.com/"

  livecheck do
    url :url
    strategy :github_latest
  end

  auto_updates true
  depends_on macos: :tahoe

  app "TilingBud.app"
  binary "#{appdir}/TilingBud.app/Contents/Helpers/tilingbud"

  zap trash: [
    "~/.config/TilingBud",
    "~/Library/Application Support/TilingBud",
    "~/Library/Preferences/com.quantor.TilingBud.plist",
  ]
end
