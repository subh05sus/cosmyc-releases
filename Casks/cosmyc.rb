# Homebrew cask for Cosmyc. Lives at Casks/cosmyc.rb in subh05sus/cosmyc-releases:
#   brew tap subh05sus/cosmyc https://github.com/subh05sus/cosmyc-releases
#   brew install --cask cosmyc
cask "cosmyc" do
  version "0.1.7"
  sha256 "c129cbd3c598c2ee03154cf589b193f4e7025b492e89e8f7189785fd938e887a"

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
