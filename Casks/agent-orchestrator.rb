cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.16.1"
  sha256 arm:   "550da8e3a3944ca67e53abe28b5d83d31aa1bb9a733581a47f692dda133286b8",
         intel: "686fe010ecb8d1f6c0dc72df22d50e551702f8839c656f33496df771d659fe5f"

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
