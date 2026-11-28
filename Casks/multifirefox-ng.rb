cask "multifirefox-ng" do
  version "3.0.0"
  sha256 "<sha256 of the release zip>"

  url "https://github.com/Weltraumschaf/MultiFirefox/releases/download/v#{version}/MultiFirefoxNG-#{version}.zip"
  name "MultiFirefox"
  desc "Launch different Firefox versions with different profiles"
  homepage "https://github.com/Weltraumschaf/MultiFirefox"

  livecheck do
    url "https://weltraumschaf.github.io/MultiFirefox/appcast.xml"
    strategy :sparkle
  end

  auto_updates true
  depends_on macos: :ventura

  app "MultiFirefoxNG.app"

  postflight_steps do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/MultiFirefoxNG.app"]
  end

  zap trash: [
    "~/Library/Caches/de.weltraumschaf.MultiFirefox",
    "~/Library/Preferences/de.weltraumschaf.MultiFirefox.plist",
  ]

  caveats <<~EOS
    MultiFirefox is not notarized by Apple. The quarantine attribute is
    removed on install so Gatekeeper does not block it.
  EOS
end
