cask "areal-harness" do
  version "0.1.43"
  sha256 "f206906a889bb024f0830edd38201c1b0662f53b85c2e546b03ae694ddab32ab"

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
