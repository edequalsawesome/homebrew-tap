cask "awesome-spaceman" do
  version "0.3.12"
  sha256 "d941b016724682ca361f5779910fed2604cce9736a5cdf38327e6ef7d58f6864"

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
