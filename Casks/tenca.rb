cask "tenca" do
  version "0.6.3"
  sha256 "32b2cafddff7f39f5ea2dbe8a53b6c81cc962c515045d26c54fbb59c5ca777aa"

  url "https://github.com/Marmanvii/tenca/releases/download/v#{version}/Tenca-macos-arm64.zip"
  name "Tenca"
  desc "Local-first meeting transcription with mic and system audio capture"
  homepage "https://github.com/Marmanvii/tenca"

  depends_on arch: :arm64
  depends_on macos: :sonoma

  app "Tenca.app"

  # The bundle is signed ad-hoc unless Developer ID secrets are configured in
  # the release workflow. Without this, Gatekeeper leaves the quarantined app
  # blocked at exec and macOS remembers that verdict for the install path.
  postflight do
    system_command "/usr/bin/xattr",
                   args: ["-dr", "com.apple.quarantine", "#{appdir}/Tenca.app"],
                   sudo: false
  end

  zap trash: [
    "~/Library/Application Support/Tenca",
    "~/Documents/Tenca",
  ]
end
