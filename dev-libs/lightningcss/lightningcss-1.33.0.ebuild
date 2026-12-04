# Copyright 2026 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

RUST_MIN_VER="1.96.0"
inherit cargo

DESCRIPTION="A CSS parser, transformer, and minifier"
HOMEPAGE="https://lightningcss.dev/"
SRC_URI="
	https://github.com/parcel-bundler/lightningcss/archive/refs/tags/v${PV}.tar.gz -> lightningcss-${PV}.tar.gz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/lightningcss-${PV}/lightningcss-${PV}-crates.tar.xz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/lightningcss-${PV}/lightningcss-${PV}-node_modules.tar.xz
"

LICENSE="MPL-2.0"
# Dependent crate licenses
LICENSE+=" Apache-2.0 ISC MIT MPL-2.0 Unicode-3.0"

SLOT="0"
KEYWORDS="~amd64"

DEPEND="net-libs/nodejs[npm]"
RDEPEND="${DEPEND}"
BDEPEND="net-libs/nodejs[npm]"
src_compile() {
	#note possibly will need node_modules someday
	#todo check if it respects gentoo cargo selection
	#gentoo complains about lack of SONAME
	npm run build-release || die
}

src_install() {
	mv lightningcss{.linux-x64-gnu,}.node
	dolib.so lightningcss.node
}
