# Copyright 2027 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

CRATES=""
RUST_MIN_VER="1.88.0"

inherit cargo

DESCRIPTION="Gzip compressor and decompressor written from scratch"
HOMEPAGE="https://github.com/glime32/degonfle"
SRC_URI="https://github.com/glime32/degonfle/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz"

LICENSE="MIT"
SLOT="0"
KEYWORDS="~amd64 ~arm64"

src_install() {
	cargo_src_install
	dodoc README.md
}
