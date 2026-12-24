class Areal < Formula
  desc "Agent harness with a terminal UI and local tool runtime"
  homepage "https://github.com/areal-project/AReaL-Harness"
  version "0.1.35"
  license "Apache-2.0"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sequoia
    depends_on xcode: :clt
    url "https://github.com/areal-project/AReaL-Harness/releases/download/v0.1.35/areal-harness-v0.1.35-aarch64-apple-darwin.tar.gz"
    sha256 "c36c81615cc9e997b21f6b299868e69a15dfa58440f42672e99fdc97fcbcb4a9"
  end
  on_linux do
    depends_on arch: :x86_64
    url "https://github.com/areal-project/AReaL-Harness/releases/download/v0.1.35/areal-harness-v0.1.35-x86_64-unknown-linux-gnu.tar.gz"
    sha256 "eaa11e384b5c66d355097a23c5e1c8fc7a486112953cc72e5fd2dc5a753b6af3"
  end

  def install
    if OS.linux?
      glibc = Utils.safe_popen_read("/usr/bin/getconf", "GNU_LIBC_VERSION").split.last
      odie "AReaL requires host glibc >= 2.35" if Version.new(glibc) < Version.new("2.35")
      odie "Install system bubblewrap at /usr/bin/bwrap" unless File.executable?("/usr/bin/bwrap")
    end
    libexec.install "bin", "libexec", "manifest.json", "LICENSE"
    cp libexec/"LICENSE", prefix/"LICENSE"
    bin.install_symlink libexec/"bin/areal" => "areal-harness"
  end

  def caveats
    <<~EOS
      Configure your model in ~/.areal/config.toml before starting a task.
      Homebrew may remove old kegs: finish tasks and stop shared services before upgrading.
      Use areal-harness service list to inspect services; upgrade never stops them automatically.
      See libexec/manifest.json for macOS CLI signing details. The CLI is not notarized.
      Python 3.9+ is required for standalone installation and upgrades.
    EOS
  end

  test do
    assert_equal "areal 0.1.35", shell_output("#{bin}/areal-harness --version").strip
    assert_path_exists libexec/"LICENSE"
    assert_path_exists libexec/"libexec/areal/areal-runtime"
    assert_path_exists libexec/"libexec/areal/areal-runtime-fs"
    assert_path_exists libexec/"libexec/areal/areal-runtime-reaper" if OS.linux?
  end
end
