cask "areal-harness" do
  version "0.1.41"
  sha256 "503fd5cc6e2a7103748116303efea3fc391a153984c8707b08635c73692c8318"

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
