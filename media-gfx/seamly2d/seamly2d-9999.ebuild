# Copyright 2025 Gentoo Authors
# Distributed under the terms of the GNU General Public License v2

EAPI=8

inherit git-r3 qmake-utils

DESCRIPTION="Cloth patternmaking software"
HOMEPAGE="https://seamly.io"
EGIT_REPO_URI="https://github.com/FashionFreedom/Seamly2D.git"

LICENSE="GPL-3"
SLOT="0"
RESTRICT="test"

DEPEND="
	dev-libs/xerces-c:=
	dev-qt/qtbase:6[concurrent,gui,network,opengl,ssl,widgets,xml]
	dev-qt/qtmultimedia:6
	dev-qt/qtsvg:6
"
RDEPEND="${DEPEND}
	app-text/poppler[utils]
"
BDEPEND="
	dev-qt/qtbase:6
	dev-qt/qttools:6[linguist]
"

src_configure() {
	eqmake6 Seamly2D.pro PREFIX="${EPREFIX}/usr"
}

src_install() {
	emake INSTALL_ROOT="${D}" install
	einstalldocs
}
