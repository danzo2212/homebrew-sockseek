#!/usr/bin/env bash
set -euo pipefail

cd "$(dirname "$0")/.."

release=$(curl -fsSL \
  https://api.github.com/repos/fiso64/sockseek/releases/latest)

version=$(echo "$release" | jq -er '.tag_name | ltrimstr("v")')

asset=$(echo "$release" | jq -ec \
  '[.assets[] | select(.name | endswith("_osx-arm64.tar.gz"))] | if length == 1 then .[0] else error("Unexpected assets") end')

url=$(echo "$asset" | jq -er '.browser_download_url')
sha=$(echo "$asset" | jq -er '.digest | ltrimstr("sha256:")')

[[ "$sha" =~ ^[a-f0-9]{64}$ ]]
[[ "$version" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]
[[ "$url" == https://github.com/fiso64/sockseek/releases/download/* ]]

cat > Formula/sockseek.rb <<FORMULA
class Sockseek < Formula
  desc "Automated Soulseek music search and download client"
  homepage "https://github.com/fiso64/sockseek"
  version "$version"
  url "$url"
  sha256 "$sha"

  depends_on :macos
  depends_on arch: :arm64

  def install
    bin.install "sockseek"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sockseek --version")
  end
end
FORMULA

echo "Formula updated to Sockseek $version"
