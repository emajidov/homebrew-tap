cask "quitonlastwindow" do
  version "1.0.0"
  sha256 "04c48d8dec7168ac0f0af7e3b79ab85b0d8a62686df8be941778a1544f274e68"

  url "https://github.com/emajidov/quitonlastwindow/releases/download/v#{version}/QuitOnLastWindow.dmg"
  name "QuitOnLastWindow"
  desc "Quits Mac apps when their last window closes"
  homepage "https://emajidov.github.io/quitonlastwindow/"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on macos: :ventura

  app "QuitOnLastWindow.app"

  preflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "QuitOnLastWindow.app"],
        chdir:          ".",
        writable_paths: ["QuitOnLastWindow.app"]
  end

  uninstall quit: "io.github.quitonlastwindow.QuitOnLastWindow"

  zap trash: "~/Library/Preferences/io.github.quitonlastwindow.QuitOnLastWindow.plist"

  caveats <<~EOS
    QuitOnLastWindow is not notarized by Apple. This cask removes the quarantine flag
    so it opens without a Gatekeeper warning.

    Allow QuitOnLastWindow under System Settings → Privacy & Security → Accessibility.
  EOS
end
