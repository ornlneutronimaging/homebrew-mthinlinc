cask "mthinlinc" do
  version "1.0.2"
  sha256 "15a7339d4823df802a44b458c98925873e232dcf73eccde18ab765afc4eff340"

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
