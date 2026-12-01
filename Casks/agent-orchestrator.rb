cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.15.8"
  sha256 arm:   "79ac545f318d2db6895b3bf51e8be19a0a71837d1007f68686364c1569dc92ce",
         intel: "6e3fd7cad3477b09eb3160a8cc5efebf4746e6e392628a5bdbf34adb9f99881b"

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
