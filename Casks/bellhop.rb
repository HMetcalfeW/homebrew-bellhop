cask "bellhop" do
  version "0.2.0,2"
  sha256 "8cf9369d0d74716855bd6d097cf23d60a87b402183f6553e4ce71da7b67ac559"

  url "https://github.com/HMetcalfeW/bellhop/releases/download/v#{version.csv.first}/Bellhop-#{version.csv.first}-#{version.csv.second}.zip"
  name "Bellhop"
  desc "Home for coding agents in the MacBook notch"
  homepage "https://github.com/HMetcalfeW/bellhop"

  depends_on macos: :sonoma

  app "Bellhop.app"

  uninstall quit:   "dev.bellhop.app",
            script: {
              executable:   "/bin/sh",
              args:         ["-c", 'hook="$1"; [ -x "$hook" ] || exit 0; pid=$$; n=0; while [ "$n" -lt 2 ]; do pid=$(ps -o ppid= -p "$pid" | tr -d " "); [ -n "$pid" ] && [ "$pid" -gt 1 ] || exit 0; case " $(ps -o args= -p "$pid") " in *"/brew.rb uninstall "*) exec "$hook" uninstall-all;; esac; n=$((n+1)); done; exit 0', "bellhop-uninstall",
                             "#{appdir}/Bellhop.app/Contents/MacOS/bellhop-hook"],
              must_succeed: false,
            }

  zap trash: [
    "~/Library/Application Support/Bellhop",
    "~/Library/Preferences/dev.bellhop.app.plist",
  ]

  caveats <<~EOS
    Open Bellhop (open -a Bellhop), then click Connect in the island at the
    top of your screen.
  EOS
end
