cask "elabrava" do
  version "0.4.6"
  sha256 "4a597cdb4ef4aee9f55de98b5da71837e01203976b863cd5f4cf38d28e3e1b59"

  url "https://github.com/1995parham/elabrava/releases/download/v#{version}/Elabrava-#{version}.zip"
  name "Elabrava"
  desc "Terminal emulator with right-to-left (Persian) text, on Ghostty's engine"
  homepage "https://github.com/1995parham/elabrava"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :tahoe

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
