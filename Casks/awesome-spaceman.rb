cask "awesome-spaceman" do
  version "0.3.11"
  sha256 "3a0198730a7081c5db91a93d3f09394b2abae52a4c3aa6924bc92e93bf07e1cc"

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
