cask "skoonmac" do
  version "1.1.0"
  sha256 "b780594b11cb804360f8a060f2cd397772679b109ce651c5356cc88c0b7c410a"

  # NOTE: this download URL is not versioned; it always serves the current release.
  # After each new SkoonMac release, bump version and recompute sha256.
  url "https://skoonmac.app/download/SkoonMac.dmg"
  name "SkoonMac"
  desc "Native, zero-telemetry macOS disk cleaner"
  homepage "https://skoonmac.app/"

  livecheck do
    url "https://skoonmac.app/appcast.xml"
    strategy :sparkle
  end

  depends_on macos: ">= :sonoma"

  app "SkoonMac.app"
end
