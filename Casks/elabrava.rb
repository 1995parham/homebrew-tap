cask "elabrava" do
  version "0.17.3"
  sha256 "5d8ca1fc63ac862c1038fb2fe5190461bdda484c075df46040ba429a0229cb31"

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
