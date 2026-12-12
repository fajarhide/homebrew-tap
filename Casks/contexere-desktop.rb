cask "contexere-desktop" do
  version "0.9.3"
  sha256 "0807acb2ae11a791bee6e6b69ca615deed2459ee48e36fb5357aaf1c5a0f7ef0"

  url "https://github.com/fajarhide/contexere/releases/download/v#{version}/contexere-desktop-v#{version}-aarch64-apple-darwin.dmg"
  name "Contexere"
  desc "Desktop app for Contexere: what your AI agents see and what it saved"
  homepage "https://github.com/fajarhide/contexere"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app reads everything through the contexere CLI, so installing one installs both,
  # and brew upgrade keeps their versions together.
  depends_on formula: "fajarhide/tap/contexere"
  depends_on arch: :arm64

  app "Contexere.app"

  # Ad-hoc signed, not notarized. Homebrew quarantines every cask and
  # (since 6.0) dropped --no-quarantine, so clear the flag ourselves or
  # the first launch is blocked by Gatekeeper.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Contexere.app"],
        writable_paths: ["{{appdir}}/Contexere.app"]
  end

  caveats <<~EOS
    Set up your agents with:
      contexere init --plan    # see what would change
      contexere init           # apply
  EOS
end
