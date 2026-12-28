cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.16.3"
  sha256 arm:   "d3c3bdbcad4a107d1a612176da1f1bdfaec4983e765bf516660f7ae1db32631a",
         intel: "036002bdc1cef822af408007f0e97775a87b1585200ae2e5731533c539b8e881"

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
