cask "launcher" do
  version "0.1.31"
  sha256 "f477350ccd1a9f1329dfb27b6a6ebfb2b3813ba7c9287a7aa1b75d3bbb9e94ca"

  url "https://github.com/sebazelonka/homebrew-tap/releases/download/launcher-v0.1.31/Launcher-0.1.31-arm64.dmg"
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
