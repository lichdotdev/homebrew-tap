# Rendered by scripts/packages.sh and pushed to lichdotdev/homebrew-tap by
# packages.yml: edit it in gockup's repository, never the tap's copy.
cask "gockup" do
  arch arm: "arm64", intel: "amd64"

  version "0.5.0"
  sha256 arm: "757ad9fdf13113df91238167962f13b415bee77227f7c79b68f5d3fd706ae37e", intel: "8ed81531d2788d2e99aff5e97fc661554b9f5d13f802061f9b1a7de9214a06d5"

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
