# Written by update.sh; edit that file instead.
class AiFilesystemAccess < Formula
  desc "Policy-controlled local file access for AI assistants over MCP"
  homepage "https://github.com/mborchuk/ai-filesystem-access"
  version "0.4.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.4.1/ai-filesystem-access_0.4.1_darwin_arm64.tar.gz"
      sha256 "d801374da27636a113131d7a73fc4cbb773453cade2e679430f709d1e6306d74"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.4.1/ai-filesystem-access_0.4.1_darwin_amd64.tar.gz"
      sha256 "bca95bc241ba8c1954de15c59ba53da102d43b54b3ce8621ec0b0905a9a73ae4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.4.1/ai-filesystem-access_0.4.1_linux_arm64.tar.gz"
      sha256 "3e740b7a75858b25f13364b06a36ba05cadde68304051456d151e4d5ee279abd"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.4.1/ai-filesystem-access_0.4.1_linux_amd64.tar.gz"
      sha256 "288a398da6c82edc07e7eebdae75b431ecb0eb40bef588b2fd7aee5623b07987"
    end
  end

  def install
    bin.install "ai-filesystem-access"
  end

  def caveats
    <<~EOS
      To give Claude Desktop access to a folder:
        ai-filesystem-access init
        ai-filesystem-access clients add claude-desktop
        ai-filesystem-access permissions grant --client claude-desktop --path ~/Work --access read_only
        ai-filesystem-access setup claude-desktop --apply
      Restart your AI clients after every upgrade.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ai-filesystem-access version")
    ENV["AI_FILESYSTEM_ACCESS_CONFIG"] = testpath/"config.yaml"
    system bin/"ai-filesystem-access", "init"
    system bin/"ai-filesystem-access", "config", "validate"
  end
end
