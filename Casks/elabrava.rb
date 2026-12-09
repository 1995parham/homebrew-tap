cask "elabrava" do
  version "0.8.2"
  sha256 "106f37ba96bdc83452ef7a0e6d494e6f830b54529969b1a804c8ade096a273ab"

  url "https://github.com/1995parham/elabrava/releases/download/v#{version}/Elabrava-#{version}.zip"
  name "Elabrava"
  desc "Terminal emulator with right-to-left (Persian) text, on Ghostty's engine"
  homepage "https://github.com/1995parham/elabrava"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :golden_gate

  app "Elabrava.app"

  # The release is signed with Elabrava's own certificate and not notarized,
  # so Gatekeeper rejects it while it is quarantined.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Elabrava.app"], must_succeed: false
  end

  zap trash: [
    "~/.config/elabrava",
    "~/.local/state/elabrava",
    "~/Library/Preferences/me.parham1995.elabrava.plist",
    "~/Library/Saved Application State/me.parham1995.elabrava.savedState",
  ]
end
