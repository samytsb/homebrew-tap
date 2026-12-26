cask "kubetaro" do
  version "0.7.0"
  sha256 "c48cac10d0aaa2bf10d0ac8a8d31a29f095c9fe22c4b6b11ec35e36a84420ffe"

  url "https://github.com/samytsb/kubetaro/releases/download/v#{version}/Kubetaro-#{version}-macos-arm64.zip"
  name "Kubetaro"
  desc "Kubernetes desktop client"
  homepage "https://github.com/samytsb/kubetaro"

  depends_on arch: :arm64
  depends_on macos: :monterey

  app "Kubetaro.app"

  zap trash: [
    "~/Library/Application Support/kubetaro",
    "~/Library/Caches/kubetaro",
    "~/Library/Logs/kubetaro",
    "~/Library/WebKit/local.kubetaro",
  ]

  caveats <<~EOS
    Kubetaro is not signed by Apple yet, so macOS blocks a new version the first time.
    Open it once, then allow it in System Settings > Privacy & Security > Open Anyway.
    Its shells, port-forwards and drains go through your own kubectl.
  EOS
end
