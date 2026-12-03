class MacReaper < Formula
  desc "Disk and memory watchdog for macOS, with a SwiftBar menu"
  homepage "https://darrenrabbs.github.io/reaper/"
  url "https://github.com/darrenrabbs/reaper/archive/refs/tags/v3.0.0b4.tar.gz"
  version "3.0.0b4"
  sha256 "c85c7e583e56b9f8cfe3f9a639cdde9a51308c638c08a33919249d3b05d3d46c"

  depends_on :macos

  def install
    bin.install "tools/mac-reaper"
    inreplace bin/"mac-reaper", "@LIBEXEC@", opt_libexec
    libexec.install "mac-reaper.sh", "mac_reaper", "reaper.py", "tools"
    (libexec/"mac-reaper.sh").chmod 0755
  end

  def caveats
    <<~EOS
      Mac Reaper 3 runs on Python 3.12 or later from Homebrew:
        brew install python
      For the menu bar icon, install SwiftBar, open it once and choose a plugin folder:
        brew install --cask swiftbar
      Then set it up for your user (background check, Python build, SwiftBar menu):
        mac-reaper setup
      Run that again after each upgrade. To remove it: mac-reaper --uninstall
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mac-reaper --version")
  end
end
