cask "improver" do
  version "5.0.0"
  sha256 "f9c78d4fbcfad90bf5a72725943e3a1d09c1b8193dc11eae1f6bb43ac2021190"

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
