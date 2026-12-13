# Homebrew cask for Cosmyc. Lives at Casks/cosmyc.rb in subh05sus/cosmyc-releases:
#   brew tap subh05sus/cosmyc https://github.com/subh05sus/cosmyc-releases
#   brew install --cask cosmyc
cask "cosmyc" do
  version "1.5.2"
  sha256 "1c198a92aaa543cea0d8b4178fabab672647c066b91da3f008e725a8b4ff555f"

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
