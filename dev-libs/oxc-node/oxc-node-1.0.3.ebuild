# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.98.0" #1.100.0 in toml file
inherit cargo

DESCRIPTION="Run TypeScript directly in Node.js, powered by Oxc"
HOMEPAGE="https://oxc.rs/"
SRC_URI="
	https://github.com/oxc-project/oxc-node/archive/refs/tags/v${PV}.tar.gz -> oxc-node-${PV}.tar.gz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/oxc-node-${PV}/oxc-node-${PV}-crates.tar.xz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/oxc-node-${PV}/oxc-node-${PV}-node_modules.tar.xz
"

LICENSE="MIT"
# Dependent crate licenses
LICENSE+=" Apache-2.0 BSD-2 BSD ISC MIT Unicode-3.0 ZLIB"
SLOT="0"
KEYWORDS="~amd64"

DEPEND="sys-apps/yarn"
RDEPEND="${DEPEND}"
BDEPEND="sys-apps/yarn"

src_prepare() {
	eapply -p0 -- package.patch
	default
}

src_compile() {
	cd packages/core || die
	#note possibly will need node_modules someday
	#todo check if it respects gentoo cargo selection
	yarn build || die
}
src_install() {
	mv packages/core/oxc-node{.linux-x64-gnu,}.node
	dolib.so packages/core/oxc-node.node
}
