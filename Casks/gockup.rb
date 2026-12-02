# Rendered by scripts/packages.sh and pushed to lichdotdev/homebrew-tap by
# packages.yml: edit it in gockup's repository, never the tap's copy.
cask "gockup" do
  arch arm: "arm64", intel: "amd64"

  version "0.1.0"
  sha256 arm: "2386fa7c2ee3a0c54ac2fdd16fbf7fb2602d9d623ce5a374b8adf5e711719051", intel: "61d0abbb978143bb32d4064284a0ffdf1e0bde6fd66b52a5795a0abfd0f5d6b1"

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
