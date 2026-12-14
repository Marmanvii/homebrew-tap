# homebrew-tap

```bash
brew trust marmanvii/tap
brew install --cask marmanvii/tap/stt-bridge
brew install --cask marmanvii/tap/tenca
```

Homebrew 7 refuses casks from third-party taps until the tap is trusted; the
first command is that one-time consent. Each cask installs its app into
`/Applications` and clears the quarantine flag, since the bundles are signed
ad-hoc rather than notarised.

Cask source for [stt-bridge](https://github.com/Marmanvii/stt-bridge) and
[tenca](https://github.com/Marmanvii/tenca).
