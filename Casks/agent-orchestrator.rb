cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.15.7"
  sha256 arm:   "be90475ed09721596e8907b53af9858729322cd85b4c0887fa39c0fd37f0087f",
         intel: "59b4dc913118d941f3a309ec3567ed0b49f9d60dd70f4137163dc754546beebd"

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
