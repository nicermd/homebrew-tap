cask "nicermd" do
  version "0.2.0"
  sha256 "775e7b24fd67197eb1377a28fd63ba7d689ed0a6ce883de42ffecd5a60bc6748"

  url "https://github.com/nicermd/nicermd/releases/download/tauri-v#{version}/Nicer.md_#{version}_universal.dmg"
  name "Nicer.md"
  desc "Zero-server markdown reader with beautiful typography"
  homepage "https://nicer.md/"

  livecheck do
    url "https://github.com/nicermd/nicermd/releases.atom"
    regex(/tauri-v?(\d+(?:\.\d+)+)/i)
    strategy :page_match
  end

  depends_on macos: :catalina

  app "Nicer.md.app"

  zap trash: [
    "~/Library/Application Support/md.nicer.app",
    "~/Library/Preferences/md.nicer.app.plist",
    "~/Library/Saved Application State/md.nicer.app.savedState",
    "~/Library/WebKit/md.nicer.app",
  ]
end
