cask "stt-bridge" do
  version "0.1.11"
  sha256 "d39547cfc93ae013bf5032105ebef9fc949a6a53f3b0f013a6d604cad07909e6"

  url "https://github.com/Marmanvii/stt-bridge/releases/download/v#{version}/STT-Bridge-macos-arm64.zip"
  name "STT Bridge"
  desc "Menu-bar app serving local MLX speech models over Deepgram or OpenAI APIs"
  homepage "https://github.com/Marmanvii/stt-bridge"

  depends_on arch: :arm64
  depends_on macos: :monterey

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
