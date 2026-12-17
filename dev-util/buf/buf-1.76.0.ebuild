# Copyright 2023 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit go-module shell-completion

DESCRIPTION="A new way of working with Protocol Buffers."
HOMEPAGE="https://buf.build/"

#go-module_set_globals

SRC_URI="
	https://github.com/bufbuild/buf/archive/refs/tags/v${PV}.tar.gz -> ${P}.tar.gz
	https://github.com/jgenco/jgenco-overlay-files/releases/download/${P}/${P}-go_mod.tar.xz
"

LICENSE="Apache-2.0 MIT BSD BSD-2 CC-BY-SA-4.0"

SLOT="0"
KEYWORDS="~amd64"
IUSE="test"
RESTRICT="!test? ( test )"

BDEPEND="
	>=dev-lang/go-1.26.7
	test? (
		dev-vcs/git
	)
"
DOCS=( CHANGELOG.md LICENSE README.md )

src_configure(){
	#the test phase d/l and installs various programs
	#They are installed in ${HOME}/.cache/buf/Linux/x86_64/bin
	sed -i '/dep_proto/d;/dep_minisign/d' make/buf/all.mk || die
	#for now
	sed -Ei "s/(test: .*) installtestwasm(.*)/\1\2/"  make/go/go.mk || die
	default
}
src_compile(){
	GOBIN="${S}/bin" go install ./cmd/{buf,protoc-gen-buf-breaking,protoc-gen-buf-lint} || die
	./bin/buf completion bash > buf
	./bin/buf completion fish > buf.fish
	./bin/buf completion zsh  > _buf
	mkdir man || die
	./bin/buf manpages man || die
}

src_install(){
	dobin "${S}/bin/"{buf,protoc-gen-buf-breaking,protoc-gen-buf-lint}
	einstalldocs
	dobashcomp buf
	dofishcomp buf.fish
	dozshcomp  _buf
	doman man/*
}

src_test(){
	#TODO: some test don't pass b/c of the missing programs
	git init || die
	git config user.email "you@example.com" || die
	git config user.name "Your Name" || die
	git add . && git commit -m "init" > /dev/null || die
	emake test
}
