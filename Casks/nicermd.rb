cask "nicermd" do
  version "0.3.0"
  sha256 "d44dabc39c7ccd5867ed0b56904cb26309a4a0b16120ef20dc6f752a0837b457"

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
