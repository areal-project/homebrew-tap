cask "areal-harness" do
  version "0.1.40"
  sha256 "446ce52ad261614c51344026dc04b5c797f0ff6e4e71e65aa048e530507ee150"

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
