cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.15.10"
  sha256 arm:   "670f750d871847f7914fddd32c17261d2ddd6f213c9e541a3135f31228436c47",
         intel: "1250047f49512ae71af8224f4d7ccd65c2bd2f260f546a1688dec0ee78ddbcda"

  url "https://github.com/AgentWrapper/agent-orchestrator/releases/download/v#{version}/agent-orchestrator-darwin-#{arch}.zip",
      verified: "github.com/AgentWrapper/agent-orchestrator/"
  name "Agent Orchestrator"
  desc "Orchestrator for running parallel coding agents"
  homepage "https://github.com/AgentWrapper/agent-orchestrator"

  livecheck do
    url :url
    strategy :github_latest
  end

  # The app self-updates via electron-updater from GitHub Releases, so Homebrew
  # only installs the initial version and must not fight the in-app updater.
  auto_updates true
  depends_on macos: :big_sur

  app "Agent Orchestrator.app"

  zap trash: [
    "~/.ao",
    "~/Library/Logs/Agent Orchestrator",
  ]
end
