cask "awesome-spaceman" do
  version "0.3.10"
  sha256 "894f18fdd7f67e18c957d739f9e5fb6a9c81abc82398582c49e7dab013268242"

  url "https://github.com/edequalsawesome/spaceman/releases/download/awesome-v#{version}/Awesome-Spaceman-#{version}-arm64.zip"
  name "Awesome Spaceman"
  desc "Tiling window manager with keyboard-controlled tab groups"
  homepage "https://github.com/edequalsawesome/spaceman"

  livecheck do
    url :homepage
    regex(/^awesome-v(\d+\.\d+\.\d+)$/i)
    strategy :git
  end

  conflicts_with cask: "spaceman"
  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Spaceman.app"
  binary "#{appdir}/Spaceman.app/Contents/MacOS/spaceman"

  uninstall quit: "anomaly.spaceman"
end
