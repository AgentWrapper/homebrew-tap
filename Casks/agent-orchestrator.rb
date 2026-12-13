cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.16.0"
  sha256 arm:   "3abf949afda44423cc7ec3cbb4a0d94f9cd569a37955ad35984575f3f54ba603",
         intel: "c4776cc8e2b8a9ea6384b4f681fc39b4acb0d2602ea70e7021dccf9c1ef807b3"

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
  depends_on formula: "tmux"
  depends_on macos: :big_sur

  app "Agent Orchestrator.app"

  zap trash: [
    "~/.ao",
    "~/Library/Logs/Agent Orchestrator",
  ]
end
