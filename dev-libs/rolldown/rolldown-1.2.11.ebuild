# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.98.1"
inherit cargo

DESCRIPTION="Fast JavaScript bundler in Rust, designed for the future of Vite"
HOMEPAGE="https://rolldown.rs/"
SRC_URI="
	https://github.com/rolldown/rolldown/archive/refs/tags/v${PV}.tar.gz -> rolldown-${PV}.tar.gz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/rolldown-${PV}/rolldown-${PV}-crates.tar.xz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/rolldown-${PV}/rolldown-${PV}-node_modules.tar.xz
"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+="
	Apache-2.0 BSD-2 BSD Boost-1.0 CC0-1.0 ISC MIT MIT-0 MPL-2.0
	Unicode-3.0 ZLIB
"

SLOT="0"
KEYWORDS="~amd64"

DEPEND="
	dev-libs/oxc-node
	sys-apps/yarn
"
RDEPEND="${DEPEND}"
BDEPEND="
	dev-libs/oxc-node
	sys-apps/yarn
"
src_prepare() {
	eapply -p0 -- "package.patch"
	ln -s "${EPREFIX}/usr/$(get_libdir)/oxc-node.node" \
		"packages/rolldown/node_modules/@oxc-node/core-linux-x64-gnu/oxc-node.linux-x64-gnu.node" || die
	default
}
src_compile() {
	cd packages/rolldown || die
	#note possibly will need node_modules someday
	#todo check if it respects gentoo cargo selection
	yarn build-binding --release || die
}

src_install() {
	mv packages/rolldown/src/rolldown-binding{.linux-x64-gnu,}.node
	dolib.so packages/rolldown/src/rolldown-binding.node
}
