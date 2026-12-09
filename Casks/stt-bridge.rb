cask "stt-bridge" do
  version "0.1.8"
  sha256 "0c7530bb19c664963dc1d6f581ac9df28b5b5848dae5abd73e6edf0f66f2270b"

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
