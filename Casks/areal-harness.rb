cask "areal-harness" do
  version "0.1.39"
  sha256 "9604fdbe0f55205fcfd1a8cb74b0fdbb56fdeaa9183bccc1f87abf8aa0c30f89"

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
