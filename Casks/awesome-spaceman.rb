cask "awesome-spaceman" do
  version "0.3.7"
  sha256 "daa377a5d2b27b29729ac5cda4a300e6a345659104b668e006ab8e82c8c5bc8f"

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
