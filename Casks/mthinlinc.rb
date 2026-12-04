cask "mthinlinc" do
  version "1.0.1"
  sha256 "c138c07eb62e2c1f9a9093df0fe727a5b808ec5af052510f7954c141478438b0"

  url "https://github.com/ornlneutronimaging/homebrew-mthinlinc/releases/download/v#{version}/mThinLinc-#{version}.zip"
  name "mThinLinc"
  desc "Apple Silicon native ThinLinc remote desktop client"
  homepage "https://github.com/ornlneutronimaging/homebrew-mthinlinc"

  depends_on macos: :sonoma
  depends_on arch: :arm64

  app "mThinLinc.app"

  # The app is not notarised, so remove the quarantine attribute that would
  # otherwise make Gatekeeper refuse to open it; other attributes stay.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/mThinLinc.app"]
  end

  zap trash: [
    "~/Library/Application Support/mThinLinc",
    "~/Library/Caches/app.mthinlinc.client",
    "~/Library/Preferences/app.mthinlinc.client.plist",
    "~/Library/Saved Application State/app.mthinlinc.client.savedState",
  ]
end
