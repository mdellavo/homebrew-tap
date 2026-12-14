cask "pass-macos" do
  version "0.2.0"
  sha256 "3bc49b7cd06f80a099e2b1e07bdfd4d19c7fe862c0867efaf8deea5855cac053"

  url "https://github.com/mdellavo/pass-macos/releases/download/v#{version}/pass-macos-#{version}.zip"
  name "Pass for macOS"
  desc "Graphical client for pass, the standard Unix password manager"
  homepage "https://github.com/mdellavo/pass-macos"

  livecheck do
    url :url
    strategy :github_latest
  end

  depends_on formula: ["gnupg", "pass", "pinentry-mac"]
  depends_on macos: ">= :sonoma"

  app "Pass for macOS.app"

  zap trash: [
    "~/Library/Preferences/io.github.mdellavo.pass-macos.plist",
    "~/Library/Saved Application State/io.github.mdellavo.pass-macos.savedState",
  ]

  caveats <<~EOS
    This build is not signed with an Apple Developer ID, so macOS blocks the first launch.
    Open Pass for macOS once, then go to System Settings → Privacy & Security and click
    "Open Anyway" next to the message about it. You only need to do this once per version.

    macOS also treats every upgrade as a new app: if you use Auto-Type, allow
    Pass for macOS again in System Settings → Privacy & Security → Accessibility.

    Pass for macOS asks for your GnuPG passphrase through pinentry-mac. If decryption fails,
    add this line to ~/.gnupg/gpg-agent.conf and run `gpgconf --kill gpg-agent`:

      pinentry-program #{HOMEBREW_PREFIX}/bin/pinentry-mac
  EOS
end
