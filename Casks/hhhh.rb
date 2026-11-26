cask "hhhh" do
  version "0.7.0"
  sha256 "245fd9f6b08fa4724a2a14e05e1e4dc738a3358bf13cc88a5acf8df452fac7e9"

  url "https://github.com/realjru/hhhh/releases/download/v0.7.0/hhhh-0.7.0.dmg"
  name "hhhh"
  desc "Local task cards for AI coding sessions across tools"
  homepage "https://github.com/realjru/hhhh"

  depends_on macos: :sonoma

  app "hhhh.app"

  uninstall quit: "local.tasktrace.desktop"
  zap trash: "~/Library/Application Support/TaskTrace"

  caveats <<~CAVEATS
    If macOS says it can't verify the developer the first time you open hhhh:
    macOS 15 and later: open it once, then choose System Settings → Privacy & Security → Open Anyway.
    macOS 14: right-click hhhh in Applications and choose Open.
    Or run: xattr -dr com.apple.quarantine "/Applications/hhhh.app"
    Before removing it, use Settings → Storage → Uninstall hhhh to take its hooks out of your AI tools.
  CAVEATS
end
