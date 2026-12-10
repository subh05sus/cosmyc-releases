# Homebrew cask for Cosmyc. Lives at Casks/cosmyc.rb in subh05sus/cosmyc-releases:
#   brew tap subh05sus/cosmyc https://github.com/subh05sus/cosmyc-releases
#   brew install --cask cosmyc
cask "cosmyc" do
  version "1.0.2"
  sha256 "809e1718486f960e47b9127aff561e2a1ed40c8082e977cf8b331b5969b2a7be"

  url "https://github.com/subh05sus/cosmyc-releases/releases/download/v#{version}/Cosmyc_#{version}_universal.dmg"
  name "Cosmyc"
  desc "A little universe in your notch: tasks, focus timer, notes and calendar"
  homepage "https://cosmyc.space/"

  depends_on macos: ">= :sonoma"
  auto_updates true

  app "Cosmyc.app"

  # Cosmyc isn't notarized yet: lift the quarantine so it opens without the right-click dance.
  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{appdir}/Cosmyc.app"], sudo: false
  end

  zap trash: [
    "~/Library/Application Support/space.cosmyc.app",
    "~/Library/Preferences/space.cosmyc.app.plist",
    "~/Library/Caches/space.cosmyc.app",
  ]
end
