# Written by update.sh; edit that file instead.
class AiFilesystemAccess < Formula
  desc "Policy-controlled local file access for AI assistants over MCP"
  homepage "https://github.com/mborchuk/ai-filesystem-access"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.0/ai-filesystem-access_0.6.0_darwin_arm64.tar.gz"
      sha256 "2462ac0ddb5f98549e3980c712ba1522fd317ea45f46da1ef163ce47c7a19998"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.0/ai-filesystem-access_0.6.0_darwin_amd64.tar.gz"
      sha256 "67955fc528b852c31fa914d9c780ab4a3997ce30ebb8609773baf79052f6965b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.0/ai-filesystem-access_0.6.0_linux_arm64.tar.gz"
      sha256 "5d0b37ce4d65d9ed1530b7ee1efd9af7bb9d496b77b911d674efddded5435f13"
    end
    on_intel do
      url "https://github.com/mborchuk/ai-filesystem-access/releases/download/v0.6.0/ai-filesystem-access_0.6.0_linux_amd64.tar.gz"
      sha256 "21a3f527685fb36b3cd5461d57e53c18541de69afcdf7222c5fc3cecd1658455"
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
