cask "areal-harness" do
  version "0.1.37"
  sha256 "27d994ce1ee8032fc22463cca361986bff67d6f9b09304df9a1895763f8f4827"

  url "https://github.com/areal-project/AReaL-Harness/releases/download/gui-v#{version}/AReaLHarness-#{version}-macos-arm64.dmg"
  name "AReaL Harness"
  desc "Desktop client for the AReaL Harness agent runtime"
  homepage "https://github.com/areal-project/AReaL-Harness"

  auto_updates true
  conflicts_with cask: "areal-harness@beta"
  depends_on arch: :arm64
  depends_on macos: ">= :sequoia"

  app "AReaL Harness GUI.app"
end
