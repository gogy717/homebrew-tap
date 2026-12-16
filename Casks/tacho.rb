cask "tacho" do
  version "0.1.1"
  sha256 "79134a349e2feabdd171084bdbfae00199b9b5cc57ecc5aa1574b711c1589377"

  url "https://github.com/gogy717/tacho/releases/download/v#{version}/Tacho-#{version}.zip"
  name "Tacho"
  desc "Menu bar token meter for AI coding CLIs"
  homepage "https://github.com/gogy717/tacho"

  depends_on macos: :sonoma

  app "Tacho.app"

  uninstall quit: "io.github.gogy717.tacho"

  zap trash: [
    "~/Library/Application Support/Tacho",
    "~/Library/Preferences/io.github.gogy717.tacho.plist",
  ]

  caveats <<~EOS
    Tacho is unsigned: it has only an ad-hoc signature and is not notarized, so macOS
    refuses to open it while it is quarantined. Clear the flag once:
      xattr -dr com.apple.quarantine #{appdir}/Tacho.app
  EOS
end
