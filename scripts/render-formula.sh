#!/usr/bin/env bash
# Writes Formula/clona.rb for a clona-cli release from the release's checksums.txt.
#
# Usage:  scripts/render-formula.sh VERSION [CHECKSUMS_FILE]
#   VERSION         release tag, with or without the leading v (v0.2.0 or 0.2.0)
#   CHECKSUMS_FILE  local checksums.txt; downloaded from the release when omitted
set -euo pipefail

# Where clona-cli releases are served, laid out as <base>/download/<tag>/<asset> as install.sh reads them.
download_base="${CLONA_DOWNLOAD_BASE:-https://github.com/clonahq/clona-cli/releases}"
version="${1:?usage: render-formula.sh VERSION [CHECKSUMS_FILE]}"
version="${version#v}"
tag="v${version}"
checksums="${2:-}"

if [ -z "$checksums" ]; then
  checksums=$(mktemp)
  trap 'rm -f "$checksums"' EXIT
  curl -fsSL "${download_base}/download/${tag}/checksums.txt" -o "$checksums"
fi

sha() {
  local asset="$1"
  local sum
  sum=$(awk -v f="$asset" '$2 == f || $2 == ("*" f) { print $1; exit }' "$checksums")
  if ! [[ "$sum" =~ ^[0-9a-f]{64}$ ]]; then
    echo "no sha256 for $asset in checksums.txt" >&2
    exit 1
  fi
  printf '%s' "$sum"
}

darwin_arm64=$(sha clona-darwin-arm64.tar.gz)
darwin_amd64=$(sha clona-darwin-amd64.tar.gz)
linux_arm64=$(sha clona-linux-arm64.tar.gz)
linux_amd64=$(sha clona-linux-amd64.tar.gz)
base="${download_base}/download/${tag}"

mkdir -p Formula
cat > Formula/clona.rb <<RUBY
class Clona < Formula
  desc "Hardware-isolated Linux sandboxes, snapshots and forks from the shell"
  homepage "https://clonahq.com"
  version "${version}"

  on_macos do
    on_arm do
      url "${base}/clona-darwin-arm64.tar.gz"
      sha256 "${darwin_arm64}"
    end
    on_intel do
      url "${base}/clona-darwin-amd64.tar.gz"
      sha256 "${darwin_amd64}"
    end
  end

  on_linux do
    on_arm do
      url "${base}/clona-linux-arm64.tar.gz"
      sha256 "${linux_arm64}"
    end
    on_intel do
      url "${base}/clona-linux-amd64.tar.gz"
      sha256 "${linux_amd64}"
    end
  end

  def install
    bin.install "clona"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/clona --version")
  end
end
RUBY
echo "Formula/clona.rb: ${tag}"
