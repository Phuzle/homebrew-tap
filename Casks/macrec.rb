# Written by Phuzle/MacRec scripts/release.sh. Don't edit by hand.
cask "macrec" do
  version "0.1.0"
  sha256 "a23d75435c00252296367139110f9a1cdfb152b2cd4ef7ea78d05346b5caf1c3"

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

  zap trash: [
    "~/Library/Application Support/MacRec",
    "~/Library/Preferences/dev.phuzle.MacRec.plist",
  ]
end
