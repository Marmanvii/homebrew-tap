# homebrew-tap

```bash
brew trust marmanvii/tap
brew install --cask marmanvii/tap/stt-bridge
```

Homebrew 7 refuses casks from third-party taps until the tap is trusted; the
first command is that one-time consent. The cask installs `STT-Bridge.app` into
`/Applications` and clears the quarantine flag, since the bundle is signed ad-hoc
rather than notarised.

Cask source for [stt-bridge](https://github.com/Marmanvii/stt-bridge).
