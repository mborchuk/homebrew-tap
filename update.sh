#!/usr/bin/env bash
# Points the formula at a release, using the checksums published with it.
#   ./update.sh 0.5.0
set -euo pipefail
version="${1:?usage: update.sh <version>}"
version="${version#v}"
cd "$(dirname "$0")"
base="https://github.com/mborchuk/ai-filesystem-access/releases/download/v$version"
sums="$(curl -fsSL "$base/SHA256SUMS")"
sha() {
  local s
  s="$(awk -v f="ai-filesystem-access_${version}_$1.tar.gz" '$2 == f { print $1 }' <<<"$sums")"
  [[ "$s" =~ ^[0-9a-f]{64}$ ]] || { echo "no checksum for $1" >&2; exit 1; }
  echo "$s"
}
darwin_arm64="$(sha darwin_arm64)" darwin_amd64="$(sha darwin_amd64)"
linux_arm64="$(sha linux_arm64)" linux_amd64="$(sha linux_amd64)"
cat > Formula/ai-filesystem-access.rb <<RUBY
# Written by update.sh; edit that file instead.
class AiFilesystemAccess < Formula
  desc "Policy-controlled local file access for AI assistants over MCP"
  homepage "https://github.com/mborchuk/ai-filesystem-access"
  version "$version"
  license "MIT"

  on_macos do
    on_arm do
      url "$base/ai-filesystem-access_${version}_darwin_arm64.tar.gz"
      sha256 "$darwin_arm64"
    end
    on_intel do
      url "$base/ai-filesystem-access_${version}_darwin_amd64.tar.gz"
      sha256 "$darwin_amd64"
    end
  end

  on_linux do
    on_arm do
      url "$base/ai-filesystem-access_${version}_linux_arm64.tar.gz"
      sha256 "$linux_arm64"
    end
    on_intel do
      url "$base/ai-filesystem-access_${version}_linux_amd64.tar.gz"
      sha256 "$linux_amd64"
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
RUBY
echo "Formula/ai-filesystem-access.rb: $version"
