cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.16.2"
  sha256 arm:   "b6ec2ce5da8ab05175e31b8f7de26f4e886b3c10dfff46d44582a19dd8d8746f",
         intel: "cd0b9c6350c6f11c9f062c15d77febed58a1c8dbcec693ff6305f4872dfa873c"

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
