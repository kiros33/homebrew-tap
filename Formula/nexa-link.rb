# Homebrew formula for the nexa-link command-line program.
# The release workflow fills in the version and checksums (packaging/render-manifests.sh).
class NexaLink < Formula
  desc "Peer-to-peer tunnel for RDP, Screen Sharing, SSH, and PowerShell"
  homepage "https://github.com/SosomLab/nexa-link"
  version "0.2.6"
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    on_arm do
      url "https://github.com/SosomLab/nexa-link/releases/download/v0.2.6/nexa-link-0.2.6-macos-arm64-portable.tar.gz"
      sha256 "9adac8c0eb6d1092cc429680c62fc5ce588a60b6b36c3aa07a5ad225eb8f8aca"
    end
    on_intel do
      url "https://github.com/SosomLab/nexa-link/releases/download/v0.2.6/nexa-link-0.2.6-macos-x64-portable.tar.gz"
      sha256 "19420f560c6b4081b962b5bcdf3827e9b445e33e37e2fa7bf15dd29bb806feae"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/SosomLab/nexa-link/releases/download/v0.2.6/nexa-link-0.2.6-linux-x64-portable.tar.gz"
      sha256 "01e3d6916da5fd42e007a3c796da7ac0a502f79134a1d024956cbc42ff5d272f"
    end
  end

  def install
    # Only the program is installed. The bundle's nexa-link-data folder is left out on purpose:
    # with it beside the program, the device identity would live in the Cellar and be lost on upgrade.
    exe = Dir["nexa-link", "*/nexa-link"].first
    odie "nexa-link was not found in the archive" if exe.nil?
    bin.install exe => "nexa-link"
    # The license, the privacy note and the third-party notices travel with the program.
    notices = Dir["{.,*}/{LICENSE.md,PRIVACY.md,README.md,THIRD-PARTY.txt}"]
    doc.install notices unless notices.empty?
  end

  def caveats
    <<~EOS
      This installs the command-line program only. No service is registered.
      Settings, the device identity and the allow list live in your user settings folder.

        nexa-link id                         # this device's ID
        nexa-link allow <other ID> rdp       # on the PC you want to reach
        nexa-link expose                     # on the PC you want to reach
        nexa-link connect <ID> rdp           # on the PC you sit at

      To start it at login (the path below stays valid across upgrades):
        nexa-link autostart --enable --program "#{opt_bin}/nexa-link"
      Free for personal and noncommercial use (PolyForm Noncommercial 1.0.0).
    EOS
  end

  test do
    # Nothing here touches the network.
    assert_match version.to_s, shell_output("#{bin}/nexa-link --version")
  end
end
