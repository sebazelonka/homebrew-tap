cask "opentraffic" do
  version "0.0.8"
  sha256 "bf394ebb78aff1eec4688f034f47363861d6aba5dfe9c242e40e4e74e86074c9"

  url "https://open-traffic-site.vercel.app/downloads/OpenTraffic-#{version}.dmg"
  name "OpenTraffic"
  desc "Menu bar app that routes links to the right app"
  homepage "https://open-traffic-site.vercel.app/"

  depends_on :macos

  app "OpenTraffic.app"

  # Quit the app before replacing the bundle so brew upgrade does not need a
  # manual quit/reopen.
  preflight_steps do
    terminate_process "OpenTraffic"
  end

  # The app is ad-hoc signed; without this, Gatekeeper blocks the first launch.
  # Install steps run sandboxed and cannot launch apps, so there is no relaunch
  # here: LaunchServices starts OpenTraffic again on the next link click.
  postflight_steps do
    run "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "{{appdir}}/OpenTraffic.app"]
  end
end
