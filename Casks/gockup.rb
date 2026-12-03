# Rendered by scripts/packages.sh and pushed to lichdotdev/homebrew-tap by
# packages.yml: edit it in gockup's repository, never the tap's copy.
cask "gockup" do
  arch arm: "arm64", intel: "amd64"

  version "0.2.0"
  sha256 arm: "434dbe5e23782904acde6ad9ce815adaee52d2499f8c81979020613e9f0456b6", intel: "2b36069fb065d27a21e9d56374e024f43c51f4740a5adfda2e90610dba39f6f5"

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
