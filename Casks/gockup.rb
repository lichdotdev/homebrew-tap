# Rendered by scripts/packages.sh and pushed to lichdotdev/homebrew-tap by
# packages.yml: edit it in gockup's repository, never the tap's copy.
cask "gockup" do
  arch arm: "arm64", intel: "amd64"

  version "0.3.0"
  sha256 arm: "0328cef1b8d713e63381d5f3d03d15433ce4cc3c49925a6430c9e7f2d95696b2", intel: "2908bb33adbeccf2f2d19981ced1de73705c00d305e993867aeb3b845239399a"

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
