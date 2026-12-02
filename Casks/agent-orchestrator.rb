cask "agent-orchestrator" do
  arch arm: "arm64", intel: "x64"

  version "0.15.9"
  sha256 arm:   "9f1fb64d6ca6436279304b5abc807433d7b73bfad99fde634eacf48136b008ed",
         intel: "0de8e5c7569e81addd1d2391a038f69f11bbd0bdae9323d93262f53ebef53627"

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
