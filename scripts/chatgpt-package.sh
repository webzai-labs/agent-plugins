#!/usr/bin/env bash
# Builds the ChatGPT upload ZIP for one product: chatgpt/<product>/{plugin.json,mcp.json}
# plus chatgpt/<product>/assets/ and the product folder's skills/, README.md and LICENSE, laid out flat as
# ChatGPT expects. The ChatGPT manifests live outside the product folder so Claude's
# plugin directory, which reads only <product>/, never sees mcp.json and its OAuth block.
set -euo pipefail
product="${1:?usage: scripts/chatgpt-package.sh <product>}"
root="$(cd "$(dirname "$0")/.." && pwd)"
[ -f "$root/chatgpt/$product/plugin.json" ] || { echo "no chatgpt/$product/plugin.json" >&2; exit 1; }
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT
cp "$root/chatgpt/$product/plugin.json" "$root/chatgpt/$product/mcp.json" "$work/"
cp -R "$root/$product/skills" "$root/chatgpt/$product/assets" "$work/"
cp "$root/$product/README.md" "$root/$product/LICENSE" "$work/"
out="$root/dist/$product-chatgpt.zip"
mkdir -p "$root/dist"
rm -f "$out"
(cd "$work" && zip -qr "$out" .)
echo "$out"
