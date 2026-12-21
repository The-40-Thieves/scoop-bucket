#!/usr/bin/env bash
# Downloads an agent-graph release's Windows archive and Scoop manifest into <dir>, and fails
# unless the manifest installs exactly that archive, pinned to its recomputed sha256.
#
# Usage: verify-agent-graph.sh <tag> <dir>
set -euo pipefail

tag=$1
cd "$2"
repo=The-40-Thieves/agent-graph
stem="agent-graph-${tag}-x86_64-pc-windows-msvc"

gh release download "$tag" -R "$repo" --clobber \
  -p SHA256SUMS.txt -p agent-graph.json -p "${stem}.zip"
actual=$(sha256sum "${stem}.zip" | awk '{ print $1 }')
if ! grep -Fxq "${actual}  ${stem}.zip" SHA256SUMS.txt; then
  echo "::error::SHA256SUMS.txt does not list ${stem}.zip with sha256 ${actual}"
  exit 1
fi
# Comparing the whole object also rejects any extra key, such as an installer script.
if ! jq -e --arg version "${tag#v}" --arg hash "$actual" --arg stem "$stem" \
  --arg url "https://github.com/${repo}/releases/download/${tag}/${stem}.zip" '
    .version == $version and
    .architecture == {"64bit": {url: $url, hash: $hash, extract_dir: $stem}} and
    .bin == ["agent-graph.exe", "agent-graph-mcp.exe"] and
    (keys - ["version", "description", "homepage", "license", "architecture", "bin",
      "checkver", "autoupdate"]) == []
  ' agent-graph.json >/dev/null; then
  echo "::error::agent-graph.json does not match ${tag} and its verified archive"
  exit 1
fi
echo "Verified agent-graph.json for ${tag}"
