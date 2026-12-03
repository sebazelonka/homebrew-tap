cask "launcher" do
  version "0.1.29"
  sha256 "f09abb2073f375e8ac6e0e99c0c4b61d5bf1d7b06a25fa5686b1e46cc8a1c438"

  url "https://github.com/sebazelonka/homebrew-tap/releases/download/launcher-v0.1.29/Launcher-0.1.29-arm64.dmg"
  name "Launcher"
  desc "Keyboard-driven launcher for macOS"
  homepage "https://github.com/navulio/launcher"

  depends_on macos: :sequoia
  depends_on arch: :arm64

  app "Launcher.app"

  # The beta is signed with Apple Development and is not notarized yet; strip
  # the quarantine flag like the OpenTraffic cask does, so Gatekeeper does not
  # block the first launch. Remove this once the app is notarized.
  preflight_steps do
    terminate_process "Launcher"
  end

  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/Launcher.app"]
  end
end
