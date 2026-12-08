cask "stt-bridge" do
  version "0.1.5"
  sha256 "f69ab75bd16ed9654bb7f71df78b27a0944307bd70a5bb86af57765bf4c42c00"

  url "https://github.com/Marmanvii/stt-bridge/releases/download/v#{version}/STT-Bridge-macos-arm64.zip"
  name "STT Bridge"
  desc "Menu-bar app serving local MLX speech models over Deepgram or OpenAI APIs"
  homepage "https://github.com/Marmanvii/stt-bridge"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "STT-Bridge.app"

  # The bundle is signed ad-hoc rather than notarised. Without this, Gatekeeper
  # leaves the quarantined app blocked at exec and macOS remembers that verdict
  # for the install path.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/STT-Bridge.app"],
                   sudo: false
  end

  zap trash: "~/Library/Application Support/STTBridge"
end
