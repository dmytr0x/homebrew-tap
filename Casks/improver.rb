cask "improver" do
  version "4.1.0"
  sha256 "1ea52eae486cd2b4eb280fec302962b9157b7e35d0d9357a51b24f531617644d"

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
