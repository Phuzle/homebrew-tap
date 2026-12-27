# Written by Phuzle/MacRec scripts/release.sh. Don't edit by hand.
cask "macrec" do
  version "0.2.0"
  sha256 "24ff2f81989d5cff42d1d70937083e6c9d51ff74ed90e9eeb359e0334df2dd60"

  url "https://github.com/Phuzle/MacRec/releases/download/v#{version}/MacRec-#{version}.zip"
  name "MacRec"
  desc "Screen recorder with separate mic and system audio tracks and auto-zoom"
  homepage "https://github.com/Phuzle/MacRec"

  depends_on formula: "ffmpeg"
  depends_on macos: :sequoia

  app "MacRec.app"

  # Releases aren't notarized (no Developer ID yet). Without this, Gatekeeper
  # refuses to open the app Homebrew downloaded.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/MacRec.app"]
  end

  uninstall quit: "dev.phuzle.MacRec"

  # The S3 secret and the Google Drive sign-in are one login Keychain item. Not there is fine.
  zap script: {
        executable:   "/usr/bin/security",
        args:         ["delete-generic-password", "-s", "dev.phuzle.MacRec", "-a", "secrets"],
        must_succeed: false,
      },
      trash:  [
        "~/Library/Application Support/MacRec",
        "~/Library/Preferences/dev.phuzle.MacRec.plist",
      ]
end
