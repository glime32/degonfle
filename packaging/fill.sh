#!/bin/sh
# Once the release is on GitHub: writes the checksums into a copy of the package files, in the folder given.
set -eu
here=$(dirname "$(readlink -f "$0")")
out=${1:?usage: fill.sh FOLDER}
v=0.1.1
repo=https://github.com/glime32/degonfle
mkdir -p "$out"
cp -r "$here"/. "$out"
rm "$out/fill.sh" "$out/dist.sh"
curl -sfLo "$out/degonfle-$v.tar.gz" "$repo/archive/refs/tags/v$v.tar.gz"
curl -sfLo "$out/win.zip" "$repo/releases/download/v$v/degonfle-$v-windows-x86_64.zip"
src256=$(sha256sum "$out/degonfle-$v.tar.gz" | cut -d' ' -f1)
src512=$(sha512sum "$out/degonfle-$v.tar.gz" | cut -d' ' -f1)
win=$(sha256sum "$out/win.zip" | cut -d' ' -f1)
# Nix hashes the unpacked tree, not the archive: filled only where nix is installed
sri=@SRC_SRI@
if command -v nix-prefetch-url >/dev/null; then
	sri=$(nix hash convert --hash-algo sha256 --to sri "$(nix-prefetch-url --unpack "$repo/archive/refs/tags/v$v.tar.gz")")
fi
find "$out" -type f ! -name '*.gz' ! -name '*.zip' -exec sed -i \
	-e "s/@SRC_SHA256@/$src256/" -e "s/@SRC_SHA512@/$src512/" -e "s/@WIN_SHA256@/$win/" -e "s|@SRC_SRI@|$sri|" {} +
# OBS and the Ubuntu PPA build from the source tree with debian/ at its root
tar xf "$out/degonfle-$v.tar.gz" -C "$out"
cp -r "$out/debian" "$out/degonfle-$v/"
cp "$out/degonfle-$v.tar.gz" "$out/rpm/"
rm "$out/win.zip"
