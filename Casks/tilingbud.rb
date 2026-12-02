# TilingBud's cask, kept up to date by its release workflow (github.com/christo-ph/tilingbud):
#   brew install --cask christo-ph/tap/tilingbud
cask "tilingbud" do
  version "1.0.0"
  sha256 "caa61477e8e524676a6be9be76c50ea45c00c78ba95e8f9707ab9fdfdf371b82"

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
