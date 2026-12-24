# Homebrew tap of samytsb

```sh
brew install --cask samytsb/tap/kubetaro
```

[Kubetaro](https://github.com/samytsb/kubetaro) is a Kubernetes desktop client. This installs the
Mac app (Apple silicon, macOS 12 or later) and `brew upgrade` keeps it up to date.

The app isn't signed by Apple yet, so macOS blocks each new version the first time. Open it once,
then go to System Settings > Privacy & Security and click Open Anyway.

To remove it, along with its settings, cache and logs:

```sh
brew uninstall --zap --cask kubetaro
```
