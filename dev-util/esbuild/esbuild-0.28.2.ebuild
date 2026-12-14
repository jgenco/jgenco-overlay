# Copyright 2022 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module

DESCRIPTION="An extremely fast JavaScript and CSS bundler and minifier "
HOMEPAGE="https://esbuild.github.io/"

EGO_SUM=(
	"golang.org/x/sys v0.0.0-20220715151400-c0bba94af5f8/go.mod"
	"golang.org/x/sys v0.0.0-20220715151400-c0bba94af5f8"
	)
go-module_set_globals

SRC_URI="
	https://github.com/evanw/esbuild/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	${EGO_SUM_SRC_URI}
"

LICENSE="MIT BSD-2"
SLOT="$(ver_cut 1-2)"
KEYWORDS="~amd64"

DOCS=(README.md LICENSE.md docs/)

#test have alot of ETXTBSY errors sandbox?
#if this is fixed scripts/node_modules is needed
#and sed "906,926d" scripts/end-to-end-tests.js -i is causing problems outside of sandbbox

src_install(){
	newbin esbuild esbuild-$(ver_cut 1-2)
	einstalldocs
}
