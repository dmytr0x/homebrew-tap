cask "improver" do
  version "5.0.1"
  sha256 "a0307f169082983a1bd46b41a1500806d5ef5727abe07d51f5df085aac9683f9"

  url "https://github.com/dmytr0x/homebrew-tap/releases/download/v#{version}/Improver_#{version}_aarch64.dmg"
  name "Improver"
  desc "AI-powered text improvement tool"
  homepage "https://github.com/dmytr0x/homebrew-tap"

  auto_updates true
  depends_on arch: :arm64
  # The app requires macOS 12.2 or later.
  below_minimum_macos = OS.mac? && MacOS.full_version < "12.2"
  depends_on macos: (below_minimum_macos ? :ventura : :monterey)

  app "Improver.app"
end
