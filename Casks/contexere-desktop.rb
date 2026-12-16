cask "contexere-desktop" do
  version "0.9.5"
  sha256 "99091c4244f5e6cc748bf4af5c4e4a0e264b9e2c106d8565ab0a2ee6fa3eba7f"

  url "https://github.com/fajarhide/contexere/releases/download/v#{version}/contexere-desktop-v#{version}-aarch64-apple-darwin.dmg"
  name "Contexere"
  desc "Desktop app for Contexere: what your AI agents see and what it saved"
  homepage "https://github.com/fajarhide/contexere"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app reads everything through the contexere CLI, so installing the cask installs
  # the formula too. A cask upgrade does not upgrade the formula: run
  # brew upgrade fajarhide/tap/contexere for the CLI. From 0.9.5 that formula also
  # installs the app on Apple silicon (fajarhide/contexere#1284).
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
