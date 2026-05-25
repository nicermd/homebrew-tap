cask "nicermd" do
  version "0.1.22"
  sha256 "0903910443279a069e84e3d9fdb497baf9027f1f1911ffffc86331ec094afd04"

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
