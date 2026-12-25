cask "kubetaro" do
  version "0.5.0"
  sha256 "d88944e6171a5f00ea25ff1e2562f2ddfd8922e613cbb9f36824aeb9e914bf07"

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
