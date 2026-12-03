# Rendered by scripts/packages.sh and pushed to lichdotdev/homebrew-tap by
# packages.yml: edit it in gockup's repository, never the tap's copy.
cask "gockup" do
  arch arm: "arm64", intel: "amd64"

  version "0.6.0"
  sha256 arm: "303a048a57f7ba4036ea80329fc9b4976e56898b63f3f72ca201462f45b0421c", intel: "debc91f3b1e192224312ce7211aaf996f1fa989004ade3a398cbeb5f870f98e9"

  url "https://github.com/lichdotdev/gockup/releases/download/v#{version}/gockup_darwin_#{arch}.tar.gz"
  name "gockup"
  desc "Mockups drawn with your real Gio components"
  homepage "https://github.com/lichdotdev/gockup"

  depends_on macos: ">= :ventura"

  app "gockup.app"
  binary "#{appdir}/gockup.app/Contents/MacOS/gockup"

  # signed ad hoc and not notarized: Gatekeeper refuses a quarantined copy. The
  # checksums above pin the archive to the project's own release.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/gockup.app"]
  end

  zap trash: [
    "~/Library/Application Support/gockup",
    "~/Library/Caches/gockup",
  ]
end
