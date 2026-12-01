cask "hhhh" do
  version "0.7.1"
  sha256 "62f91aaec96c36a46660e1ae34907488c3f85bbc8f66fa4644f3023cbc46f8d6"

  url "https://github.com/realjru/task-trace/releases/download/v0.7.1/hhhh-0.7.1.dmg"
  name "hhhh"
  desc "Lightweight task cards summarizing context and status across AI sessions"
  homepage "https://github.com/realjru/task-trace"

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
