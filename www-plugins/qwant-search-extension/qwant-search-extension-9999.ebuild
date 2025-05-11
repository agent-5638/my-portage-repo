# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

DESCRIPTION=""
HOMEPAGE=""
SRC_URI="/var/db/distfiles/qwant-search-extension.node_modules.tar"
EGIT_REPO_URI="${CODEDIR}/qwant-search-extension https://github.com/Qwant/qwant-search-extension.git"
inherit git-r3

LICENSE="GPL-3"
SLOT="0"
KEYWORDS=""

DEPEND=""
RDEPEND="${DEPEND}"
BDEPEND="sys-apps/yarn
net-libs/nodejs"

src_prepare(){
	unpack qwant-search-extension.node_modules.tar
	default_src_prepare
}
src_compile(){
	yarn build
}
src_install(){
	insinto /usr/lib64/firefox/browser/plugin
	newins build/firefox.zip qwant-search-extension.zip
}


