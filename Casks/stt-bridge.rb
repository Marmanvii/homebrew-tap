cask "stt-bridge" do
  version "0.1.2"
  sha256 "cb00bbe2f9d256b7c57f3fcfaa4e5969b0e43ed483909bb17a640e4dd529b9cf"

  url "https://github.com/Marmanvii/stt-bridge/releases/download/v#{version}/STT-Bridge-macos-arm64.zip"
  name "STT Bridge"
  desc "Menu-bar app serving local MLX speech models over Deepgram or OpenAI APIs"
  homepage "https://github.com/Marmanvii/stt-bridge"

  depends_on arch: :arm64
  depends_on macos: ">= :monterey"

  app "STT Bridge.app"

  zap trash: "~/Library/Application Support/STTBridge"
end
