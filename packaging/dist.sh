#!/bin/sh
# Builds the release files in dist/: static Linux binaries (x86_64, ARM64) and the Windows one.
# ZIG=/path/to/zig LIER=/path/to/windows-linker sh packaging/dist.sh
# With APPIMAGE=dir (holding mksquashfs and runtime-x86_64), also builds an AppImage.
set -eu
cd "$(dirname "$0")/.."
lib=$(dirname "$ZIG")/lib/libc
std=$(rustc --print sysroot)
v=$(sed -n 's/^version = "\(.*\)"/\1/p' Cargo.toml)
name=degonfle
docs="LICENSE README.md README.fr.md"

export CARGO_TARGET_AARCH64_UNKNOWN_LINUX_MUSL_LINKER=rust-lld
export CARGO_TARGET_X86_64_PC_WINDOWS_GNULLVM_LINKER="$LIER"
export CARGO_PROFILE_RELEASE_STRIP=symbols

thirdparty() {
	printf 'This program contains the Rust standard library (MIT or Apache-2.0) and the %s.\n\n' "$1"
	cat "$std/share/doc/rust/LICENSE-MIT" 2>/dev/null || true
	printf '\n'
	cat "$2"
}

linux() {
	cargo build --release --locked --target "$1"
	mkdir -p "dist/$2"
	cp "target/$1/release/$name" $docs "dist/$2/"
	thirdparty "musl C library" "$lib/musl/COPYRIGHT" > "dist/$2/LICENCES-TIERS.txt"
	tar --sort=name --owner=0 --group=0 --numeric-owner --mtime=@0 -C dist -cf - "$2" | gzip -9n > "dist/$name-$v-linux-$3.tar.gz"
}

linux x86_64-unknown-linux-musl $name-$v x86_64
linux aarch64-unknown-linux-musl $name-$v-aarch64 aarch64

cargo build --release --locked --target x86_64-pc-windows-gnullvm
mkdir -p dist/win
cp target/x86_64-pc-windows-gnullvm/release/$name.exe $docs dist/win/
thirdparty "mingw-w64 runtime" "$lib/mingw/COPYING" > dist/win/LICENCES-TIERS.txt
python3 - dist/win dist/$name-$v-windows-x86_64.zip <<'PY'
import os, sys, zipfile
src, out = sys.argv[1:]
with zipfile.ZipFile(out, "w") as z:
    for f in ("degonfle.exe", "LICENSE", "README.md", "README.fr.md", "LICENCES-TIERS.txt"):
        i = zipfile.ZipInfo(f, (1980, 1, 1, 0, 0, 0))
        i.compress_type = zipfile.ZIP_DEFLATED
        i.external_attr = 0o644 << 16
        with open(os.path.join(src, f), "rb") as h:
            z.writestr(i, h.read())
PY

if [ -n "${APPIMAGE:-}" ]; then
	app=dist/app
	mkdir -p $app/usr/bin $app/usr/share/licenses/$name
	cp dist/$name-$v/$name $app/usr/bin/
	cp LICENSE dist/$name-$v/LICENCES-TIERS.txt $app/usr/share/licenses/$name/
	ln -sf usr/bin/$name $app/AppRun
	"$APPIMAGE/mksquashfs" $app dist/app.squashfs -root-owned -noappend -all-time 0 -mkfs-time 0 -comp zstd -no-progress > /dev/null
	cat "$APPIMAGE/runtime-x86_64" dist/app.squashfs > dist/$name-$v-x86_64.AppImage
	chmod +x dist/$name-$v-x86_64.AppImage
fi
