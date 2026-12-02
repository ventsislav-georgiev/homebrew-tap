cask "prosper" do
  version "2.182.0"
  sha256 "56c885296085c314a02afb148ba7e4f8a0bee0055b7d912713d828383787d630"

  url "https://github.com/ventsislav-georgiev/prosper/releases/download/v#{version}/Prosper-#{version}.zip"
  name "Prosper"
  desc "Local-LLM inline autocomplete, command palette, and clipboard history"
  homepage "https://github.com/ventsislav-georgiev/prosper"

  # No auto_updates: let `brew upgrade` manage Prosper like any other cask
  # (auto_updates true made Homebrew skip it unless --greedy / named explicitly).
  # Sparkle still serves in-app updates for users who installed outside Homebrew.
  depends_on macos: :sequoia

  app "Prosper.app"

  # Prosper is notarized, but a quarantined download still asks once on first
  # launch. Strip the quarantine flag on install so `brew install` is prompt-free.
  postflight_steps do
    run "/usr/bin/xattr",
        args:           ["-dr", "com.apple.quarantine", "{{appdir}}/Prosper.app"],
        writable_paths: ["Prosper.app"],
        writable_base:  :appdir
  end

  zap trash: [
    "~/Library/Application Support/Prosper",
    "~/Library/Caches/eu.illegible.prosper",
    "~/Library/HTTPStorages/eu.illegible.prosper",
    "~/Library/Preferences/com.prosper.app.plist",
    "~/Library/Preferences/eu.illegible.prosper.plist",
  ]
end
